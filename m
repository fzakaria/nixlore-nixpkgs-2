From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dwz: init at 0.14
Date: Sun, 29 Aug 2021 05:19:27 +0000
Message-ID: <136078.c907731298@nixpkgs.nixlore.dev>
In-Reply-To: <136078@nixpkgs.nixlore.dev>
References: <136078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136078#issuecomment-907731298
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136078` at 9a6bc12d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dwz

  3 suggestions:

- warning: unused-argument

Unused argument: `cmake`.
Near pkgs/development/tools/misc/dwz/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, cmake, elfutils }:
  |                          ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/dwz/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/dwz/default.nix:22:5:
```
   |
22 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 136078` at 9a6bc12d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dwz

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/dwz/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `cmake`.
Near pkgs/development/tools/misc/dwz/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, cmake, elfutils }:
  |                          ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/dwz/default.nix:22:5:
```
   |
22 |     license = licenses.gpl3;
   |     ^
```
