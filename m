From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rarely, my system can't run any new graphical application and gives me errors like "Cannot open display"
Date: Tue, 13 Sep 2022 21:42:40 +0000
Message-ID: <110494.c1245982500@nixpkgs.nixlore.dev>
In-Reply-To: <110494@nixpkgs.nixlore.dev>
References: <110494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110494#issuecomment-1245982500
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I also got something similar, except that the error was prepended with `Maximum number of clients reached`:
```
$ konsole
Maximum number of clients reachedqt.qpa.xcb: could not connect to display :0
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
```
After some research it seems that there is a maximum number of allowed connections to X and that some applications like to make lots of connections (looking at you chromium). You can see the most greedy applications using:
```
$ lsof -U +c 15 | cut -f1 -d' ' | sort | uniq -c | sort -rn | head -3
   1138 chromium
    177 .kded5-wrapped
    136 .konsole-wrappe
```
In my case just closing chromium solved my issue.

However I'm not sure if it is linked with the above problem as the error message is not including the `maximum nomber of clients`.
