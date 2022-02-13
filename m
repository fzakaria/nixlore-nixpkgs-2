From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 7.1 -> 7.2
Date: Sun, 13 Feb 2022 14:28:33 +0000
Message-ID: <159820.c1038156475@nixpkgs.nixlore.dev>
In-Reply-To: <159820@nixpkgs.nixlore.dev>
References: <159820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159820#issuecomment-1038156475
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 159820` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wineWowPackages.waylandFull

  22 packages built:

- grapejuice
- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- winbox
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull
- wine64Packages.waylandFull
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.unstable
- wineWowPackages.unstableFull
- yabridge
- yabridgectl
```
error: builder for '/nix/store/lnkr96m6ksjixylyiryzzrmcx7x5pg0q-wine-wow-7.0-rc2-wayland.drv' failed with exit code 1;
       last 10 log lines:
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:209979: dlls/winewayland.drv/options.o] Error 1
       > In file included from /build/source/dlls/winewayland.drv/systray.c:44:
       > /build/source/dlls/winewayland.drv/waylanddrv.h:33:10: fatal error: pointer-constraints-unstable-v1-client-protocol.h: No such file or directory
       >    33 | #include "pointer-constraints-unstable-v1-client-protocol.h"
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:210006: dlls/winewayland.drv/systray.o] Error 1
       > builder for '/nix/store/lnkr96m6ksjixylyiryzzrmcx7x5pg0q-wine-wow-7.0-rc2-wayland.drv' failed with exit code 2
       For full logs, run 'nix log /nix/store/lnkr96m6ksjixylyiryzzrmcx7x5pg0q-wine-wow-7.0-rc2-wayland.drv'.
```
I wonder if that's related at all?
