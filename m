From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: refactor
Date: Tue, 29 Jun 2021 03:07:51 +0000
Message-ID: <128584.c870194823@nixpkgs.nixlore.dev>
In-Reply-To: <128584@nixpkgs.nixlore.dev>
References: <128584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128584#issuecomment-870194823
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can be tested with
```nix
{ config, pkgs, ...}:

{
  nixpkgs.overlays = let
    # Replace with the rev of the latest commit
    aRev = "b1ada8bd70a3cc0f7fdeea4003eac540946a7069";
    pkgsArtturin = builtins.fetchTarball {
      url = "https://github.com/Artturin/nixpkgs/archive/${aRev}.tar.gz";
    };
    artturinOverlay = self: super: {
      artturin = super.callPackage pkgsArtturin { config = super.config; };
    };
  in [
    artturinOverlay
  ];

  home.packages = with pkgs; [
    artturin.dwarf-fortress-packages.dwarf-fortress-full
  ];
}
```
backup `$HOME/.local/share/df_linux` first
