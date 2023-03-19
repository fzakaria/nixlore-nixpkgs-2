From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sun, 19 Mar 2023 10:11:27 +0000
Message-ID: <221229.c1475189642@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1475189642
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank, 

`nixGL` worked for me. 


![image](https://user-images.githubusercontent.com/757125/226168424-fe977e6d-8e90-4b33-9948-5001686f0cd2.png)


Still little bit worried about many disabled flags (may be not related to PR, just testing from PR branch on how it works):

````
dz@pop-os:~/github.com/dzmitry-lahoda/lahoda-xyz$ export NIXPKGS_ALLOW_UNFREE=1 && nix run --impure github:guibou/nixGL#nixGLIntel -- nix run github:euank/nixpkgs/anki-native#anki
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Gtk-Message: 10:06:35.608: Failed to load module "appmenu-gtk-module"
Gtk-Message: 10:06:35.666: Failed to load module "canberra-gtk-module"
Gtk-Message: 10:06:35.667: Failed to load module "canberra-gtk-module"
Qt info: 

GL Type: desktop
Surface Type: OpenGL
Surface Profile: CompatibilityProfile
Surface Version: 4.6
QSG RHI Backend: OpenGL
Using Supported QSG Backend: yes
Using Software Dynamic GL: no
Using Multithreaded OpenGL: yes

Init Parameters:
  *  application-name Anki 
  *  browser-subprocess-path /nix/store/yvzb35h37fjdcypkvd1cvk761rqv16d0-qtwebengine-6.4.2/libexec/QtWebEngineProcess 
  *  create-default-gl-context  
  *  disable-features ConsolidatedMovementXY,InstalledApp,BackgroundFetch,WebOTP,WebPayments,WebUSB,PictureInPicture 
  *  disable-setuid-sandbox  
  *  disable-speech-api  
  *  enable-features NetworkServiceInProcess,TracingServiceInProcess 
  *  enable-threaded-compositing  
  *  in-process-gpu  
  *  use-gl desktop 
 
Starting main loop...
.....
Qt warning: QPainter::setCompositionMode: Painter not active 
Qt warning: QPainter::end: Painter not active, aborted 
Qt warning: QPainter::begin: Paint device returned engine == 0, type: 2 
Qt warning: QPainter::setCompositionMode: Painter not active 
Qt warning: QPainter::end: Painter not active, aborted 
Qt warning: QPainter::begin: Paint device returned engine == 0, type: 2 
Qt warning: QPainter::setCompositionMode: Painter not active 
Qt warning: QPainter::end: Painter not active, aborted 
JS warning /_anki/js/browser_editor.js:4 No version information available for component [tex]/noerrors
JS warning /_anki/js/browser_editor.js:4 No version information available for component [tex]/mathtools
JS warning /_anki/js/browser_editor.js:4 No version information available for component [tex]/mhchem


```
