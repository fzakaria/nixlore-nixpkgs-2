From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-bin: Fail to start on Wayland, could not load plugin "wayland-egl"
Date: Mon, 28 Jun 2021 12:40:47 +0000
Message-ID: <128485.c869650296@nixpkgs.nixlore.dev>
In-Reply-To: <128485@nixpkgs.nixlore.dev>
References: <128485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128485#issuecomment-869650296
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``QT_QPA_PLATFORM=wayland onlyoffice-desktopeditors``:
```
This application failed to start because it could not find or load the Qt platform plugin "wayland"
in "".

Available platform plugins are: linuxfb, minimal, offscreen, vnc, xcb.

Reinstalling the application may fix this problem.
fish: Job 1, 'QT_QPA_PLATFORM=wayland onlyoff…' terminated by signal SIGABRT (Abort)
```
Onlyoffice does not start.

 ``QT_QPA_PLATFORM=xcb onlyoffice-desktopeditors``:
```
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
Qt: Failed to create XKB context!
Use QT_XKB_CONFIG_ROOT environmental variable to provide an additional search path, add ':' as separator to provide several search paths and/or make sure that XKB configuration data directory contains recent enough contents, to update please see http://cgit.freedesktop.org/xkeyboard-config/ .
```
Onlyoffice starts and is working fine but ``xprop`` tells me that it is running through ``xwayland`` :(
