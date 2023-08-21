From: "sacsbrainz" <sacsbrainz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failed to create symbolic link '/nix/store/2qywk18bv432ca2znk21964hbm1xkl41-user-units/xdg-desktop-portal-hyprland.service': File exists
Date: Mon, 21 Aug 2023 13:44:30 +0000
Message-ID: <249645.c1686360197@nixpkgs.nixlore.dev>
In-Reply-To: <249645@nixpkgs.nixlore.dev>
References: <249645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249645#issuecomment-1686360197
X-GitHub-Login: sacsbrainz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have not removed the
  
```
xdg = {
    portal = {
      enable = true;
      extraPortals = with pkgs; [
       xdg-desktop-portal-hyprland
      ];
    };
 };
```

from my config file
and ran
```sudo nixos-rebuild switch --upgrade```

so i am expecting this brings in the new update where the portal stuffs default

then i ran


```
[sacs@nixos:~]$ systemctl --user status xdg-desktop-portal-hyprland
○ xdg-desktop-portal-hyprland.service - Portal service (Hyprland implementation)
     Loaded: loaded (/etc/systemd/user/xdg-desktop-portal-hyprland.service; static)
     Active: inactive (dead)
```
