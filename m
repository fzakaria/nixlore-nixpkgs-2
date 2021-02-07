From: "jdnixx" <jdnixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/libinput: change mouse device defaults
Date: Sun, 07 Feb 2021 16:11:40 +0000
Message-ID: <110350.c774700578@nixpkgs.nixlore.dev>
In-Reply-To: <110350@nixpkgs.nixlore.dev>
References: <110350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350#issuecomment-774700578
X-GitHub-Login: jdnixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm not sure if this could be the source of the problem or not but I've been having issues with my Logitech G602 for the past few weeks on unstable. I just remembered I saw the red text telling me `services.xserver.libinput.*` (everything except `enable`) was deprecated, so I was like, ok cool I'll just move all my configuration.nix options under that, to be under `libinput.touchpad`.

Now, the touchpad is still fine but the mouse does this weird thing where after a few seconds of inactivity, upon moving it it seems to be totally disabled for ~2s before finally waking up and functioning again. I also reinstalled nixos from scratch about a week ago, and since then for some reason, now it does that AND the extra side buttons (everything besides left/right/middle,scroll/back/forward) doesn't work. xev reports nothing from those buttons and also nothing during that 2s disabled period prior to waking up.

Output of my `nixos-option services.xserver.libinput -r`:
```
trace: Obsolete option `services.xserver.libinput.accelProfile' is used. It was renamed to `services.xserver.libinput.touchpad.accelProfile'.
services.xserver.libinput.accelProfile = "adaptive";
trace: Obsolete option `services.xserver.libinput.accelSpeed' is used. It was renamed to `services.xserver.libinput.touchpad.accelSpeed'.
services.xserver.libinput.accelSpeed = null;
trace: Obsolete option `services.xserver.libinput.additionalOptions' is used. It was renamed to `services.xserver.libinput.touchpad.additionalOptions'.
services.xserver.libinput.additionalOptions = "";
trace: Obsolete option `services.xserver.libinput.buttonMapping' is used. It was renamed to `services.xserver.libinput.touchpad.buttonMapping'.
services.xserver.libinput.buttonMapping = null;
trace: Obsolete option `services.xserver.libinput.calibrationMatrix' is used. It was renamed to `services.xserver.libinput.touchpad.calibrationMatrix'.
services.xserver.libinput.calibrationMatrix = null;
trace: Obsolete option `services.xserver.libinput.clickMethod' is used. It was renamed to `services.xserver.libinput.touchpad.clickMethod'.
services.xserver.libinput.clickMethod = "clickfinger";
trace: Obsolete option `services.xserver.libinput.disableWhileTyping' is used. It was renamed to `services.xserver.libinput.touchpad.disableWhileTyping'.
services.xserver.libinput.disableWhileTyping = true;
services.xserver.libinput.enable = true;
trace: Obsolete option `services.xserver.libinput.horizontalScrolling' is used. It was renamed to `services.xserver.libinput.touchpad.horizontalScrolling'.
services.xserver.libinput.horizontalScrolling = true;
trace: Obsolete option `services.xserver.libinput.leftHanded' is used. It was renamed to `services.xserver.libinput.touchpad.leftHanded'.
services.xserver.libinput.leftHanded = false;
trace: Obsolete option `services.xserver.libinput.middleEmulation' is used. It was renamed to `services.xserver.libinput.touchpad.middleEmulation'.
services.xserver.libinput.middleEmulation = false;
services.xserver.libinput.mouse.accelProfile = "adaptive";
services.xserver.libinput.mouse.accelSpeed = null;
services.xserver.libinput.mouse.additionalOptions = "";
services.xserver.libinput.mouse.buttonMapping = null;
services.xserver.libinput.mouse.calibrationMatrix = null;
services.xserver.libinput.mouse.clickMethod = null;
services.xserver.libinput.mouse.dev = null;
services.xserver.libinput.mouse.disableWhileTyping = false;
services.xserver.libinput.mouse.horizontalScrolling = true;
services.xserver.libinput.mouse.leftHanded = false;
services.xserver.libinput.mouse.middleEmulation = true;
services.xserver.libinput.mouse.naturalScrolling = false;
services.xserver.libinput.mouse.scrollButton = null;
services.xserver.libinput.mouse.scrollMethod = "twofinger";
services.xserver.libinput.mouse.sendEventsMode = "enabled";
services.xserver.libinput.mouse.tapping = true;
services.xserver.libinput.mouse.tappingDragLock = true;
trace: Obsolete option `services.xserver.libinput.naturalScrolling' is used. It was renamed to `services.xserver.libinput.touchpad.naturalScrolling'.
services.xserver.libinput.naturalScrolling = true;
trace: Obsolete option `services.xserver.libinput.scrollButton' is used. It was renamed to `services.xserver.libinput.touchpad.scrollButton'.
services.xserver.libinput.scrollButton = 3;
trace: Obsolete option `services.xserver.libinput.scrollMethod' is used. It was renamed to `services.xserver.libinput.touchpad.scrollMethod'.
services.xserver.libinput.scrollMethod = "twofinger";
trace: Obsolete option `services.xserver.libinput.sendEventsMode' is used. It was renamed to `services.xserver.libinput.touchpad.sendEventsMode'.
services.xserver.libinput.sendEventsMode = "enabled";
trace: Obsolete option `services.xserver.libinput.tapping' is used. It was renamed to `services.xserver.libinput.touchpad.tapping'.
services.xserver.libinput.tapping = true;
trace: Obsolete option `services.xserver.libinput.tappingDragLock' is used. It was renamed to `services.xserver.libinput.touchpad.tappingDragLock'.
services.xserver.libinput.tappingDragLock = false;
services.xserver.libinput.touchpad.accelProfile = "adaptive";
services.xserver.libinput.touchpad.accelSpeed = null;
services.xserver.libinput.touchpad.additionalOptions = "";
services.xserver.libinput.touchpad.buttonMapping = null;
services.xserver.libinput.touchpad.calibrationMatrix = null;
services.xserver.libinput.touchpad.clickMethod = "clickfinger";
services.xserver.libinput.touchpad.dev = null;
services.xserver.libinput.touchpad.disableWhileTyping = true;
services.xserver.libinput.touchpad.horizontalScrolling = true;
services.xserver.libinput.touchpad.leftHanded = false;
services.xserver.libinput.touchpad.middleEmulation = false;
services.xserver.libinput.touchpad.naturalScrolling = true;
services.xserver.libinput.touchpad.scrollButton = 3;
services.xserver.libinput.touchpad.scrollMethod = "twofinger";
services.xserver.libinput.touchpad.sendEventsMode = "enabled";
services.xserver.libinput.touchpad.tapping = true;
services.xserver.libinput.touchpad.tappingDragLock = false;
```
