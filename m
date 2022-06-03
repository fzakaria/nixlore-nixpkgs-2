From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia=5Fx11:_390.147_=E2=86=92_390.151,_470.10?= =?utf-8?q?3.01_=E2=86=92_470.129.06,_510.68.02_=E2=86=92_515.48.07?=
Date: Fri, 03 Jun 2022 13:28:19 +0000
Message-ID: <173859.c1145966014@nixpkgs.nixlore.dev>
In-Reply-To: <173859@nixpkgs.nixlore.dev>
References: <173859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173859#issuecomment-1145966014
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain what I need to change to use it with wayland + xwayland? There isn't much documentation on using wayland. Thanks!

I'm using greetd to launch sway, sway is configured via home-manager. pretty much all I've done is:

give sway `extraOptions = [ "--unsupported-gpu" ];`

add some of these env vars people have reported are useful
```
XDG_SESSION_TYPE = "wayland";
MOZ_ENABLE_WAYLAND = "1";
CLUTTER_BACKEND = "wayland";
SDL_VIDEODRIVER = "wayland";
_JAVA_AWT_WM_NONREPARENTING = "1";
NO_AT_BRIDGE = "1";
QT_QPA_PLATFORM = "wayland";
QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
XDG_CURRENT_DESKTOP = "sway";
```

I'm not really using this overlay but you can check out an example config

https://github.com/nix-community/nixpkgs-wayland#nvidia-users

---

there's quite a bit of flickering and some programs just launch completely black or crash so you need to launch them with flags like:

`code --disable-gpu-sandbox`

zoom was a super big pain and needed to be forced to x11 and also remove alpha in the config

add `enableAlphaBuffer=false` to `~/.config/zoomus.conf` general & run with `QT_QPA_PLATFORM=xcb zoom --no-sandbox`
