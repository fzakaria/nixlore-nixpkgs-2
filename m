From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops / python2.7-cffi fails to build on unstable
Date: Mon, 11 Jan 2021 12:09:22 +0000
Message-ID: <108964.c757911492@nixpkgs.nixlore.dev>
In-Reply-To: <108964@nixpkgs.nixlore.dev>
References: <108964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108964#issuecomment-757911492
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current "workaround" is to use an older version of nixpkgs, but that's not sustainable for long 56bb1b0f7a33e5d487dc2bf2e846794f4dcb4d01 was the last nixos-unstable build that worked, ed4d6a8eff74b3b6e372778b64d9a90e6c8c93aa was the last nixos-unstable-small that worked.

This error appears to be caused by the gcc9 -> gcc10 transition, per `git bisect run nix-build . -A pkgs.python2Packages.cffi`


```
git bisect start
# good: [29f9a107883a28f4330943689cea8debbb3f1713] python3Packages.cffi: 1.14.3 -> 1.14.4
git bisect good 29f9a107883a28f4330943689cea8debbb3f1713
# bad: [499792889db010e29213963544b0de7f5af66fe0] Merge pull request #108198 from lblasc/luajit-2020-12-29
git bisect bad 499792889db010e29213963544b0de7f5af66fe0
# good: [ed4d6a8eff74b3b6e372778b64d9a90e6c8c93aa] linux-hardened: Switch to 5.10
git bisect good ed4d6a8eff74b3b6e372778b64d9a90e6c8c93aa
# bad: [22daf1c8ff31dc203bb71c2920fc43fe03af7075] mp4v2: fix build on gcc10
git bisect bad 22daf1c8ff31dc203bb71c2920fc43fe03af7075
# good: [d87de5dd7d19ae873bc8ba265da317912b795519] Merge staging-next into staging
git bisect good d87de5dd7d19ae873bc8ba265da317912b795519
# good: [7f8fcb20844ca6bae59e518fca6d616a292c94ef] Merge pull request #102723 from r-ryantm/auto-update/poppler-glib
git bisect good 7f8fcb20844ca6bae59e518fca6d616a292c94ef
# bad: [b1b3ca79073ba82b551906fd11cc0ca086f81894] gcc: make -fcommon default on gcc10
git bisect bad b1b3ca79073ba82b551906fd11cc0ca086f81894
# good: [ed85c4f3c87c32cebfc74506773b1604cbaf2167] Merge staging-next into staging
git bisect good ed85c4f3c87c32cebfc74506773b1604cbaf2167
# good: [0fb4e8c4c3429399431ba90bf89f51422f3f80a3] gdk-pixbuf: enable debug info
git bisect good 0fb4e8c4c3429399431ba90bf89f51422f3f80a3
# good: [3a3b682793042046233421a60deb71e4d0750bb6] Merge pull request #103674 from chkno/lcms-src-fix
git bisect good 3a3b682793042046233421a60deb71e4d0750bb6
# good: [2d9193f9f032c52594d90eb64b8c4ffa8c615354] Merge staging-next into staging
git bisect good 2d9193f9f032c52594d90eb64b8c4ffa8c615354
# bad: [af802654b91e150fdaa8e32c29a0eefbdf953597] use gcc10 instead of gcc9
git bisect bad af802654b91e150fdaa8e32c29a0eefbdf953597
# first bad commit: [af802654b91e150fdaa8e32c29a0eefbdf953597] use gcc10 instead of gcc9
```
