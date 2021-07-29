From: "SeraphyBR" <SeraphyBR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tdesktop (telegram desktop): Window does not open (qt5ct with platformTheme "gtk")
Date: Thu, 29 Jul 2021 14:49:18 +0000
Message-ID: <131963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131963
X-GitHub-Login: SeraphyBR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to open the telegram in the awesome it does not open, and has the errors shown in the image, however if I turn like: QT_QPA_PLATFORMTHEME=fusion telegram-desktop, it works. 

A detail is that I use the config below at Home-Manager, to have a GTK theme consisting in QT:
```
    qt = {
      enable = true;
      platformTheme = "gtk";
    };
```
Searching for the problem, I arrived at the two links below:
https://bugs.archlinux.org/task/71541?project=5&string=telegram-desktop
https://forum.manjaro.org/t/stable-update-2021-07-23-kernels-nvidia-mesa-wine-firefox-thunderbird-virtualbox/74937/3

From the first link: 
"Comment by Nick Novikov (novns) - Sunday, 18 July 2021, 20:54 GMT
I've found that it doesn't work with QT_QPA_PLATFORMTHEME=gtk2

The previous version of Telegram showed warnings about this variable and ignored it.
New version doesn't warn anymore but fails to show the window.

It shall be unset explicitely for the Telegram app somehow."

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open telegram
2. See it not open
3. ...

### Expected behavior
Telegram should open

### Screenshots
![image](https://user-images.githubusercontent.com/33378179/127511419-ab9bd029-5d39-4daa-bebe-5b5fe394c7b5.png)


### Additional context
Add any other context about the problem here.

### Notify maintainers
@primeos 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.19, NixOS, 21.11pre304626.8ecc61c91a5 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(root): `"nixos-21.11pre304626.8ecc61c91a5, home-manager, nixpkgs-21.03pre249813.26d3fbf2156"`
 - channels(seraphybr): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131963
