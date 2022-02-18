From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa.drivers: Convert hard links to symlinks
Date: Fri, 18 Feb 2022 18:27:34 +0000
Message-ID: <160267.r887626595@nixpkgs.nixlore.dev>
In-Reply-To: <160267@nixpkgs.nixlore.dev>
References: <160267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160267#pullrequestreview-887626595
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested with the below snippet and added it to the wiki page https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#mesa_updates.2Fchanges
also confirmed the symlinks with `tree $(dirname $(chase /run/opengl-driver/lib/dri/i965_dri.so))`
```nix
  hardware.opengl = let
    patched-pkgs = import (pkgs.applyPatches {
      src = pkgs.path;
      patches = [
        (pkgs.fetchpatch {
        url = "https://github.com/NixOS/nixpkgs/commit/4e199a91dc49659ea3ecd7f8e174d6ade2a1d717.patch";
        sha256 = "sha256-xgZXntLx7U120RJ78RTw3+oSmlQ2qdwfVaLM+/H6ReA=";
        })
      ];
    }) { config = pkgs.config; };
  in {
    package = patched-pkgs.mesa.drivers;
    package32 = patched-pkgs.pkgsi686Linux.mesa.drivers;
  };
```

i think we should merge this to master to unblock nixos-unstable

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
