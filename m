From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhdhomerun: 20210224 -> 20210624
Date: Fri, 30 Jul 2021 04:36:59 +0000
Message-ID: <132017.c889621936@nixpkgs.nixlore.dev>
In-Reply-To: <132017@nixpkgs.nixlore.dev>
References: <132017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132017#issuecomment-889621936
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132017` at 2f216e02 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- hdhomerun-config-gui
- kodiPackages.pvr-hdhomerun
- libhdhomerun

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libhdhomerun/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/libhdhomerun/default.nix:16:3:
```
   |
16 |   patchPhase = lib.optionalString stdenv.isDarwin ''
   |   ^
```
--------

Result of `nixpkgs-review pr 132017` at 2f216e02 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- hdhomerun-config-gui
- kodiPackages.pvr-hdhomerun
- libhdhomerun

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/libhdhomerun/default.nix:16:3:
```
   |
16 |   patchPhase = lib.optionalString stdenv.isDarwin ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libhdhomerun/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
