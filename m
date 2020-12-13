From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Application keyboard shortcuts in KDE does not work anymore... for some applications only!
Date: Sun, 13 Dec 2020 00:24:49 +0000
Message-ID: <106796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106796
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since today, I have a very strange bug: the shortcut `Ctrl-Alt-T` that I configured for running Konsole in KDE Plasma suddently stopped working. I tried to reassign it some shortcuts, either via right clicking on the KDE icon > Edit applications, or via the KDE configuration > Shortcuts > Global shortcuts, and none of them work...

But now the fun starts: if I configure this exact same shortcut for Dolphin instead... it works! Dolphin seems the same application that works, I tried with Firefox and Konsole, and with different shortcuts (`Ctrl-Alt-T`, `Ctrl-Alt-M`, `Meta-F`...). Dolphin accepts them all, and Firefox/Konsole/... do not accept it.

The only difference I can see between Dolphin and Konsole/Firefox is that Dolphin has a shortcut configured by default on my KDE (`Meta-e`).

I tried to create a new fresh user to see if the problem was from some configuration files... So on a new user, for some reason, Ctrl-Alt-T is already running the konsole by default (no idea why, I can't find where this is configured), so I tried to setup a new shortcut, like Ctrl-Alt-M/Ctrl-Alt-N to Konsole/Firefox/... and the problem is exactly the same: it's possible to assign any key on Dolphin, not any key to Firefox/Konsole.

I tried to look at the file `~/.config/kglobalshortcutsrc`, and both entries look pretty similar, in both my current user, and the new user I created:

```
# My user:
$ cat ~/.config/kglobalshortcutsrc | grep konsole -A5
[org.kde.konsole.desktop]
NewTab=none,none,Ouvrir un nouvel onglet
NewWindow=none,none,Ouvrir dans une nouvelle fenêtre
_k_friendly_name=Lancer Konsole
_launch=Ctrl+Alt+N,none,Lancer Konsole

$ cat ~/.config/kglobalshortcutsrc | grep dolphin -A3
[org.kde.dolphin.desktop]
_k_friendly_name=Dolphin
_launch=Ctrl+Alt+M,Meta+E,Dolphin

# New user:
$ cat ~/.config/kglobalshortcutsrc | grep dolphin -A3
[org.kde.dolphin.desktop]
_k_friendly_name=Dolphin
_launch=Ctrl+Alt+M,Meta+E,Lancer Dolphin

$ cat ~/.config/kglobalshortcutsrc | grep konsole -A3
[org.kde.konsole.desktop]
_k_friendly_name=Konsole
_launch=Ctrl+Alt+N,none,Lancer Konsole
```

Note that the other KDE shortcuts like `Alt-F2`, `Alt-Space`... work. Also, the personalized shortcuts works, so for now I created a personalized shortcut to be able to run the console as a **workaround**, but it would be much better to find the actual problem. 

**To Reproduce**
Steps to reproduce the behavior:
1. Install on latest nixos unstable (commit `e9158eca70a`) plasma:
```
# Enable the KDE Desktop Environment.
services.xserver.displayManager.sddm.enable = true;
services.xserver.desktopManager.plasma5.enable = true;
```
2. Create a new shortcut by right clicking in the KDE logo at the very bottom left part of the default bar, then `edit applications` and add a shortcut to Dolphin, like `Ctrl+Alt+M`: see that it works. Set similarly a shortcut to Konsole or Firefox: see that it fails. You can also go in System configurations > Shortcuts > Global shortcuts, then click on the "+" and select Firefox/Konsole directly from here:

**Expected behavior**
I'd expect global shortcuts for Firefox/Konsole to work.

**Screenshots**
![image](https://user-images.githubusercontent.com/2164118/101999829-1dc9ba80-3ce1-11eb-811a-1bb0de2884d6.png)
![image](https://user-images.githubusercontent.com/2164118/101999834-26ba8c00-3ce1-11eb-8803-c8348e6e7588.png)

**Notify maintainers**
@FRidh Not sure who is the maintainer, but I saw you created a thread on Qt issue here https://github.com/NixOS/nixpkgs/issues/102340, so you may have more information. Note that it could be completely possible that this bug is an upstream bug, but since I think to remember reading that NixOs was running Plasma with an unsupported Qt version, I thought it was better to first report it here. 
 
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a, nixos-unstable-21.03pre257780.e9158eca70a"`
 - channels(me): `"test, home-manager, nixos-unstable-21.03pre250162.34ad166a830"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106796
