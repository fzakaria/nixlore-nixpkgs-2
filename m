From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Sat, 06 Mar 2021 17:04:11 +0000
Message-ID: <115270.c791990529@nixpkgs.nixlore.dev>
In-Reply-To: <115270@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#issuecomment-791990529
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115270` at 5cb46d27 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kitsas <https://gist.github.com/3bcec4aa4a509daeb67a83d56d80d317>

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/office/kitsas/default.nix:20:3:
```
   |
20 |   configurePhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/kitsas/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/kitsas/default.nix:43:5:
```
   |
43 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `qtcreator`.
Near pkgs/applications/office/kitsas/default.nix:1:53:
```
  |
1 | { lib, mkDerivation, fetchFromGitHub, qmake, qtsvg, qtcreator, libsForQt5, libzip, pkg-config  }:
  |                                                     ^
```
--------

Result of `nixpkgs-review pr 115270` at 5cb46d27 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kitsas <https://gist.github.com/afb49240c687adcb949f6e5de88faf35>

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/office/kitsas/default.nix:20:3:
```
   |
20 |   configurePhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/kitsas/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/kitsas/default.nix:43:5:
```
   |
43 |     license = lib.licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `qtcreator`.
Near pkgs/applications/office/kitsas/default.nix:1:53:
```
  |
1 | { lib, mkDerivation, fetchFromGitHub, qmake, qtsvg, qtcreator, libsForQt5, libzip, pkg-config  }:
  |                                                     ^
```
