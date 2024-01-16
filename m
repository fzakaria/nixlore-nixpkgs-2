From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autorandr: `autorandr-kde.desktop` refers to `/usr/bin/autorandr`
Date: Tue, 16 Jan 2024 09:49:07 +0000
Message-ID: <225607.c1893398944@nixpkgs.nixlore.dev>
In-Reply-To: <225607@nixpkgs.nixlore.dev>
References: <225607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225607#issuecomment-1893398944
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled on this issue since on my side it looks like autorandr is not called when the lid state change on my laptop.
I've checked and on my side, both autorandr*.desktop files have a correct path to the autorandr binary:

``` console
❯ cat /run/current-system/sw/etc/xdg/autostart/autorandr.desktop
[Desktop Entry]
Name=Autorandr
Comment=Automatically select a display configuration based on connected devices
Type=Application
Exec=/nix/store/scdagzlf3xwgmx63s02hfwwl3x51aiw7-autorandr-1.14/bin/autorandr -c --default default
X-GNOME-Autostart-Phase=Initialization

❯ cat /run/current-system/sw/etc/xdg/autostart/autorandr-kde.desktop
[Desktop Entry]
Name=Autorandr
Comment=Automatically select a display configuration based on connected devices
Type=Application
Exec=/nix/store/scdagzlf3xwgmx63s02hfwwl3x51aiw7-autorandr-1.14/bin/autorandr -c --default default
X-Desktop-File-Install-Version=0.26
OnlyShowIn=KDE;
```

Is the issue still there for you? Here is my config:
``` console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 23.11 (Tapir), 23.11.20240108.6723fa4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(esteban): `"nixos-unstable"`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

PS: Why does the desktop files reside under `/run/current-system/sw/etc/xdg/autostart/` and not `/etc/xdg/autostart/`?
