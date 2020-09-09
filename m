From: "Poetastrophe" <Poetastrophe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After installing gnome3, XDG_CURRENT_DESKTOP is still KDE.
Date: Wed, 09 Sep 2020 10:07:34 +0000
Message-ID: <97523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97523
X-GitHub-Login: Poetastrophe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After installing gnome3 declaratively in the configuration.nix file, XDG_CURRENT_DESKTOP is not changed from my previous KDE DE. 
Leading to unexpected behaviour for xdg-open (since it tries to use kde-open5).

**To Reproduce**
Steps to reproduce the behavior:
0. Have this in your configuration.nix:
```
services.xserver.enable = true;
services.xserver.desktopManager.plasma5.enable = true;
```
1. change it to and rebuild:
```
services.xserver.enable = true;
services.xserver.desktopManager.gnome3.enable = true;
services.xserver.displayManager.gdm.enable = true;
```
2. Type the following in your terminal
```
$ echo $XDG_CURRENT_DESKTOP
```


**Expected behavior**
The terminal prints something like "Gnome3"

** What happenes instead **
It prints "KDE".

**Screenshots**
![image](https://user-images.githubusercontent.com/17691932/92584615-25b63080-f294-11ea-92d0-1a6093e20023.png)
I am on gnome :(


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1998.93b68c7cc5a (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(chris): `"home-manager"`
 - channels(root): `"nixos-20.03.1998.93b68c7cc5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97523
