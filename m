From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] haskell.packages.ghc96: Build fixes
Date: Tue, 25 Jul 2023 06:28:00 +0000
Message-ID: <245326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245326
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are Haskell package overrides to make various things build under ghc962.

This branch is based on `haskell-updates` (#240387), cc: @maralorn @cdepillabout.

I am testing the build on `x86_64-linux` with this expression:

```nix
(import ./default.nix {}).haskell.packages.ghc96.ghcWithHoogle (hp: with hp; [
  turtle
  shake
  taffybar
  xmonad
  servant
  servant-lucid
  servant-swagger
])
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245326
base-commit: 277bf961c323b6cde46932cc9308135d0687af95
