From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: genymotion failed to start
Date: Mon, 05 Jun 2023 15:28:35 +0000
Message-ID: <226867.c1577020535@nixpkgs.nixlore.dev>
In-Reply-To: <226867@nixpkgs.nixlore.dev>
References: <226867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226867#issuecomment-1577020535
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @yswtrue, have you ever made Genymotion work under Wayland ? 
For instance, on any other distribution ?
I'm not sure the support for Wayland has dropped quite officially for Genymotion or I might be wrong, maybe there is no need since it's a QT based graphic interface and platform plugins do exist for Wayland nowadays.

EDIT: To add more information, on ArchLinux, here is what I'm getting as an error 
```
Logging activities to file: /home/zwei-rex/.Genymobile/genymotion.log
2023-06-05T17:35:07+02:00 [genymotion:688184] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.

fish: Job 1, 'genymotion' terminated by signal SIGABRT (Abort)
```
### Logs of Genymotion
```
2023-04-06T11:42:34+02:00 [genymotion:315678] [qt.qpa.plugin.warning] Could not find the Qt platform plugin "wayland" in ""
2023-04-06T11:42:34+02:00 [genymotion:315678] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.

2023-04-06T11:44:01+02:00 [genymotion:316865] [qt.qpa.plugin.warning] Could not find the Qt platform plugin "wayland" in ""
2023-04-06T11:44:01+02:00 [genymotion:316865] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.

2023-04-06T11:44:04+02:00 [genymotion:316948] [qt.qpa.plugin.warning] Could not find the Qt platform plugin "wayland" in ""
2023-04-06T11:44:04+02:00 [genymotion:316948] [fatal] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.

```
@yswtrue you might want to share your exact genymotion logs

I'm running Sway and I have the following env variables set : 
```
# for qt apps
QT_QPA_PLATFORMTHEME="qt5ct"
QT_QPA_PLATFORM=wayland
# both following are disabled.
#QT_WAYLAND_FORCE_DPI=physical
#QT_WAYLAND_DISABLE_WINDOWDECORATION=1

XDG_SESSION_TYPE=wayland
XDG_SESSION_DESKTOP=sway
XDG_CURRENT_DESKTOP=sway
