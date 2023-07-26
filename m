From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Build fixes for haskell-updates branch
Date: Wed, 26 Jul 2023 05:54:34 +0000
Message-ID: <245491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245491
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are Haskell package overrides to make various things build under ghc945 and ghc962.

This branch is based on `haskell-updates` (#240387), cc: @maralorn @cdepillabout.

I am testing the build on `x86_64-linux` with this expression:

```nix
{ pkgs ? import ./default.nix {}, lib ? pkgs.lib }: let
  withPackagesVer = ghcVer: pkgs.haskell.packages.${ghcVer}.ghcWithHoogle;
  selectPackages = hp: with hp; [
    taffybar
    arbtt
    lentil
    xmonad-contrib
  ];
in
  lib.mapAttrs withPackagesVer {
    ghc96 = selectPackages;
    ghc94 = selectPackages;
  }
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245491
base-commit: 6eb0db2b60e49c9dac29ab00496eae14e595a9ca
