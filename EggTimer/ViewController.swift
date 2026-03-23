//
//  ViewController.swift
//  EggTimer
//
//  Created by Angela Yu on 08/07/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {
    
    @IBOutlet weak var progressBar: UIProgressView!
    
    let eggTimer=["Soft":300,"Medium":420,"Hard":720]
        
    var totalTime=0
    
    var secondsPassed=0
    
    var timer = Timer()
    var player: AVAudioPlayer!

    @IBOutlet weak var titleLabel: UILabel!
    
    @IBAction func hardnessSelected(_ sender: Any) {
        
        progressBar.progress=1.0
        
        
        timer.invalidate()
               
        let hardness = (sender as AnyObject).currentTitle!
               
        totalTime = eggTimer[hardness!]!
        
        progressBar.progress=0.0
        secondsPassed=0
        titleLabel.text=hardness
               
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(timerAction), userInfo: nil, repeats: true)
    }
    
    
    @objc func timerAction() {
         if secondsPassed<totalTime{
             
             secondsPassed += 1
             progressBar.progress=Float(secondsPassed)/Float(totalTime)
         }
         else{
             timer.invalidate()
             titleLabel.text="Done"
             
             let url = Bundle.main.url(forResource: "alarm_sound", withExtension: "mp3")
             player = try! AVAudioPlayer(contentsOf: url!)
             player.play()
         }
         }
    
}
