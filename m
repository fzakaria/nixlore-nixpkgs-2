From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyboard stops working for 50 minutes
Date: Thu, 15 Apr 2021 18:55:59 +0000
Message-ID: <118954.c820659729@nixpkgs.nixlore.dev>
In-Reply-To: <118954@nixpkgs.nixlore.dev>
References: <118954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118954#issuecomment-820659729
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to rule out the keyboard , when it happens, plug in another keyboard..and see what happens. Might be a bug in the USB subsystem/drivers for the keyboard.

Also what happens when you unplug your keyboard, and attached it? 
```
nix-shell -p evtest
sudo evtest
```

might be useful to run,. to capture what your keyboard is sending to the input system... you can rule out communication of the kernel -> USB -> keyboard.

you may be able to compile the usb subsystem to output more debug, or perhaps that a firmware compile time option?

looking at the video, this might be actually something with your windowing systems input manager... hmmmm.. and interesting and annoying problem, as things unfreeze when your changing focus..........

if evtest isn't blocked, then it's going to be inside gnome/patheon or some problems with Vala! . In true lets invert a language .... style ... pantheon is written it vala!!!! So get your vala debugging skills out! :-)

try also to have on screen keyboard open, and see if the terminal can receive keyboard events from that... if it does, then that gives more clues!

good luck! lets see if we can get you typing again!
