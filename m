From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar "wlr/workspaces" module unknown
Date: Tue, 01 Feb 2022 12:13:28 +0000
Message-ID: <157101.c1026779179@nixpkgs.nixlore.dev>
In-Reply-To: <157101@nixpkgs.nixlore.dev>
References: <157101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157101#issuecomment-1026779179
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use this overlay to enable experimental features in waybar
```nix
  nixpkgs.overlays = [
    (self: super: {
      waybar = super.waybar.overrideAttrs (oldAttrs: {
        mesonFlags = oldAttrs.mesonFlags ++ [ "-Dexperimental=true" ];
      });
    })
  ];
```
