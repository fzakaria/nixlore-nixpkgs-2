From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.7.4 -> 0.8.2
Date: Thu, 04 Mar 2021 02:35:43 +0000
Message-ID: <115034.c790240587@nixpkgs.nixlore.dev>
In-Reply-To: <115034@nixpkgs.nixlore.dev>
References: <115034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115034#issuecomment-790240587
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115034` at d24ee9e6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python37Packages.slither-analyzer <https://gist.github.com/89ddce0152ee8e30caac6074d7a12bf6>
- slither-analyzer <https://gist.github.com/361c778573590eaac63c4710e2c8e195> (python38Packages.slither-analyzer)
- python39Packages.slither-analyzer <https://gist.github.com/bc632de5c4d18ff9b9becda246a479b7>
- solc <https://gist.github.com/d239cc38ab83a63b4c53ac13a2b1b753> (solc_0_8)
- solc_0_7 <https://gist.github.com/da9133fcebe7f41a2d8bc41dccc125ec>

  6 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/compilers/solc/0.7.nix:53:3:
```
   |
53 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/compilers/solc/default.nix:81:5:
```
   |
81 |     checkPhase = ''
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/solc/0.7.nix:73:5:
```
   |
73 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/solc/default.nix:110:7:
```
    |
110 |       license = licenses.gpl3;
    |       ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/compilers/solc/0.7.nix:1:61:
```
  |
1 | { lib, gccStdenv, fetchzip, boost, cmake, ncurses, python3, coreutils
  |                                                             ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/compilers/solc/default.nix:4:3:
```
  |
4 | , coreutils
  |   ^
```
--------

Result of `nixpkgs-review pr 115034` at d24ee9e6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- solc_0_7 <https://gist.github.com/363880a2baa8091e2fdf04e77a9ba969>

  4 packages built:

- python37Packages.slither-analyzer <https://gist.github.com/3be2f8c3dac722b2fc46ac1fc7520f90>
- slither-analyzer <https://gist.github.com/19f9153649ca1c4bb1326ed89718a354> (python38Packages.slither-analyzer)
- python39Packages.slither-analyzer <https://gist.github.com/95c3545fea922b9067abbf232c468713>
- solc <https://gist.github.com/1b9afeda1775754136eacdaed7f63a45> (solc_0_8)

  6 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/compilers/solc/0.7.nix:53:3:
```
   |
53 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/compilers/solc/default.nix:81:5:
```
   |
81 |     checkPhase = ''
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/solc/0.7.nix:73:5:
```
   |
73 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/solc/default.nix:110:7:
```
    |
110 |       license = licenses.gpl3;
    |       ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/compilers/solc/0.7.nix:1:61:
```
  |
1 | { lib, gccStdenv, fetchzip, boost, cmake, ncurses, python3, coreutils
  |                                                             ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/compilers/solc/default.nix:4:3:
```
  |
4 | , coreutils
  |   ^
```
