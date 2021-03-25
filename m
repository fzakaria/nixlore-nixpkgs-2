From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: be explicit on whether it is python2 or python3 that is used
Date: Thu, 25 Mar 2021 15:56:08 +0000
Message-ID: <117593.c806994605@nixpkgs.nixlore.dev>
In-Reply-To: <117593@nixpkgs.nixlore.dev>
References: <117593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117593#issuecomment-806994605
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117593` at 538d09b1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages skipped due to time constraints:

- gede
- gen-oath-safe
- gitstats
- gnss-sdr
- gnubg
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.rds
- gtimelog
- qradiolink

  6 packages built successfully:

- ginac
- global
- gnuradio3_7Packages.python
- gnuradioPackages.python (gnuradio3_8Packages.python)
- grabserial
- gup

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/gup/default.nix:16:3:
```
   |
16 |   buildPhase = "make python";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/gup/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/ginac/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 117593` at 538d09b1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages skipped due to time constraints:

- gede
- gen-oath-safe
- gitstats
- gnss-sdr
- gnubg
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.rds
- gtimelog
- qradiolink

  7 packages built successfully:

- ginac
- global
- gnuradio3_7Packages.python
- gnuradioPackages.python (gnuradio3_8Packages.python)
- grabserial
- gup
- gurobi

  5 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/science/math/gurobi/default.nix:21:3:
```
   |
21 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/gup/default.nix:16:3:
```
   |
16 |   buildPhase = "make python";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/math/gurobi/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/gup/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/ginac/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2;
   |     ^
```
