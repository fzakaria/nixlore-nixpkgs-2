From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Tue, 02 Nov 2021 23:11:34 +0000
Message-ID: <143272.c958372393@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-958372393
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your advice! Yes indeed I'm on master (last synced yesterday) and have this option enabled:
```
  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the Plasma 5 Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  # Wayland will NOT be default in the meanwhile
  # https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-957323052
  services.xserver.desktopManager.plasma5.runUsingSystemd = true;
```
```
$ systemctl status --user plasma-plasmashell.service
○ plasma-plasmashell.service - KDE Plasma Workspace
     Loaded: loaded (/run/current-system/sw/share/systemd/user/plasma-plasmashell.service; linked-runtime; vendor preset: enabled)
     Active: inactive (dead)
```
Though it says "dead" for some reason (and I'm writing this from an active KDE session), `plasmashell` process is a child of systemd according to pstree
```
-+= 00001 root systemd 
...
 |-+- 01374 haizaar /nix/store/fxlbyg5bwiddyjysj9vlhhb08dizs38l-plasma-workspace-5.23.1/bin/plasmashell 
```
TZDIR is defined as well:
```
[nix-shell:~/Desktop]$ env |grep TZ
TZDIR=/etc/zoneinfo

[nix-shell:~/Desktop]$ ls -lah /etc/zoneinfo
lrwxrwxrwx 1 root root 20 Nov  3 00:29 /etc/zoneinfo -> /etc/static/zoneinfo

[nix-shell:~/Desktop]$ ls -lah /etc/static/zoneinfo
lrwxrwxrwx 1 root root 71 Jan  1  1970 /etc/static/zoneinfo -> /nix/store/x629s2442r2qfa3834rl4iqrai24fym6-tzdata-2021a/share/zoneinfo
```

Do you have any other ideas?
