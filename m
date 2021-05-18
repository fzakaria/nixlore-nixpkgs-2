From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: Update to 1.13.1.41
Date: Tue, 18 May 2021 11:06:18 +0000
Message-ID: <123490.c843076373@nixpkgs.nixlore.dev>
In-Reply-To: <123490@nixpkgs.nixlore.dev>
References: <123490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123490#issuecomment-843076373
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123490` at ff679049 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- quicksynergy
- synergy
- synergyWithoutGUI
- tests.trivial

  5 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/synergy/default.nix:60:5:
```
   |
60 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/synergy/default.nix:36:3:
```
   |
36 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/synergy/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchpatch, fetchFromGitHub, cmake, openssl, qttools
  |                ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/synergy/default.nix:59:5:
```
   |
59 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/misc/synergy/default.nix:54:3:
```
   |
54 |   checkPhase = "bin/unittests";
   |   ^
```
--------

Result of `nixpkgs-review pr 123490` at ff679049 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- quicksynergy
- synergy
- synergyWithoutGUI
