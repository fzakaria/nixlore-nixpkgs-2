From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates: ld.gold error with unreadable /lib on aarch64-linux aka nix-on-droid
Date: Sat, 22 Jan 2022 22:55:05 +0000
Message-ID: <155722.c1019372429@nixpkgs.nixlore.dev>
In-Reply-To: <155722@nixpkgs.nixlore.dev>
References: <155722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155722#issuecomment-1019372429
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the workaround described in linked nmattia/niv#332 didn't help either in this case:
```sh
cd ~/src/test && cabal2nix . > myproject.nix
```
```nix
# default.nix
{ pkgs ? import <nixpkgs> {} }:
let
   workaround140774 = hpkg: with pkgs.haskell.lib;
    overrideCabal hpkg (drv: {
        enableSeparateBinOutput = false;
    });
in workaround140774 (pkgs.haskell.packages.ghc8107.callPackage ./myproject.nix { })
```
