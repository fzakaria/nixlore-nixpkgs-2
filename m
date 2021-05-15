From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhdhomerun: 20200907 -> 20210224
Date: Sat, 15 May 2021 10:25:27 +0000
Message-ID: <123080.c841636060@nixpkgs.nixlore.dev>
In-Reply-To: <123080@nixpkgs.nixlore.dev>
References: <123080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123080#issuecomment-841636060
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123080` at 56b13f1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- kodiPackages.pvr-hdhomerun

  2 packages built successfully:

- hdhomerun-config-gui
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

Result of `nixpkgs-review pr 123080` at 56b13f1e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- kodiPackages.pvr-hdhomerun

  2 packages built successfully:

- hdhomerun-config-gui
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
