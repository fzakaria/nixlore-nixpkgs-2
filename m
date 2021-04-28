From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] darwin: Backport tbd stdenv (Big Sur support) to 20.09
Date: Wed, 28 Apr 2021 16:40:13 +0000
Message-ID: <121040.c828604463@nixpkgs.nixlore.dev>
In-Reply-To: <121040@nixpkgs.nixlore.dev>
References: <121040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121040#issuecomment-828604463
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121040` at a18f34f2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages marked as broken and skipped:

- clang-sierraHack
- clang-sierraHack-stdenv
- darwin.CF
- darwin.binutils
- darwin.binutils-unwrapped
- darwin.cctools
- darwin.configd
- darwin.libtapi
- libsForQt512.akonadi
- libsForQt512.akonadi-calendar
- ...

  279 packages skipped due to time constraints:

- boomerang
- colord-kde
- golden-cheetah
- libsForQt512.accounts-qt
- libsForQt512.alkimia
- libsForQt512.appstream-qt
- libsForQt512.ark
- libsForQt512.attica
- libsForQt512.baloo
- libsForQt512.bluedevil
- ...

  14 packages built successfully:

- darwin.darwin-stubs
- darwin.print-reexports
- libsForQt512.libdbusmenu
- libsForQt512.phonon
- libsForQt512.polkit-qt
- qt512.qmake
- qt512.qtbase
- qt512.qtdeclarative
- qt512.qtgraphicaleffects
- qt512.qtsvg
- qt512.qttools
- qt512.qttranslations
- qt512.qtwebchannel
- qt512.qtx11extras

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/darwin/darwin-stubs/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/os-specific/darwin/darwin-stubs/default.nix:12:3:
```
   |
12 |   dontBuild = true;
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/darwin/darwin-stubs/default.nix:12:3:
```
   |
12 |   dontBuild = true;
   |   ^
```
--------

Result of `nixpkgs-review pr 121040` at a18f34f2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- clang-sierraHack
- clang-sierraHack-stdenv
- libsForQt512.akonadi
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-notes
- libsForQt512.akonadi-search
- libsForQt512.akregator
- libsForQt512.elisa
- libsForQt512.kaddressbook
- ...

  267 packages skipped due to time constraints:

- golden-cheetah
- libsForQt512.accounts-qt
- libsForQt512.alkimia
- libsForQt512.appstream-qt
- libsForQt512.ark
- libsForQt512.attica
- libsForQt512.baloo
- libsForQt512.bluedevil
- libsForQt512.bluez-qt
- libsForQt512.bomber
- ...

  11 packages built successfully:

- libsForQt512.libdbusmenu
- libsForQt512.phonon
- libsForQt512.polkit-qt
- qt512.qtbase
- qt512.qtdeclarative
- qt512.qtgraphicaleffects
- qt512.qtsvg
- qt512.qttools
- qt512.qttranslations
- qt512.qtwebchannel
- qt512.qtx11extras
