From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: Overriding compiler causes duplicate GHCs on PATH
Date: Sat, 24 Oct 2020 17:30:30 +0000
Message-ID: <101580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101580
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `haskell.packages.ghc*.override { ghc = ... }` then contrary to expectations, not only the overridden GHC will be on PATH for the build, but the un-overriden one as well, which can cause the wrong one to be picked sometimes.

See https://discourse.nixos.org/t/patching-ghc-for-your-project/9614/3?u=nh2

### Steps to reproduce

Clone nixpkgs, inside create a file `duplicate-ghcs.nix` with contents:
```nix
let
  pkgs = import <nixpkgs> {};
in
  (pkgs.haskell.packages.ghc865.override (oldHaskellPackages: {
    ghc = pkgs.haskell.compiler.ghc865.overrideAttrs (old: {
      # x = 1;
    });
  })).dhall
```
Run `nix-store -qR $(NIX_PATH=nixpkgs=. nix-instantiate duplicate-ghcs.nix) | grep ghc-8.6.5`, you'll see 1 GHC in use (good):
```
/nix/store/my6xd0w33sll8ll68zyz9ppdzkvipxr7-ghc-8.6.5-src.tar.xz.drv
/nix/store/qa84fajzb5iygzgpcfz87zh971zwic48-ghc-8.6.5.drv
```
Then comment in the override:
```diff
-# x = 1;
+x = 1;
```
Now `nix-store -qR $(NIX_PATH=nixpkgs=. nix-instantiate duplicate-ghcs.nix) | grep ghc-8.6.5`, shows 2 GHCs in use (bad):
```
/nix/store/my6xd0w33sll8ll68zyz9ppdzkvipxr7-ghc-8.6.5-src.tar.xz.drv
/nix/store/qa84fajzb5iygzgpcfz87zh971zwic48-ghc-8.6.5.drv
/nix/store/yaxj0rwpys9iyh7z2am59z216dg89pb1-ghc-8.6.5.drv
```
---

Tested on 20.03 and current nixpkgs `master` commit 579daedfca6cd4e4cb79fbaf703f84e79960de98.

CC @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101580
