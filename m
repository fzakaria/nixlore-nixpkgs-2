From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qtile is missing all the ffi modules so one can't use the pulse widget
Date: Mon, 21 Mar 2022 08:18:48 +0000
Message-ID: <165079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165079
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Qtile is missing all the ffi modules so one can't use the pulse widget

### Steps to reproduce
Just install qtile and add a
```py
screens = [                                                                                                  
       Screen(                                                                                                  
             top=bar.Bar([   
                widget.PulseVolume( )
                ])
]               
```
To the config
## Technical details
There is a script that has to be run as part of the packaging process
<https://github.com/qtile/qtile/blob/master/scripts/ffibuild>
it takes care of creating the ffi modules, not sure if that will be enough or patching
https://github.com/qtile/qtile/blob/master/libqtile/widget/pulseaudio_ffi.py  to change the paths will also be required.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165079
