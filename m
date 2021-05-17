From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synergy: 1.11.1 -> 1.13.1.41
Date: Mon, 17 May 2021 12:47:00 +0000
Message-ID: <123359.c842295922@nixpkgs.nixlore.dev>
In-Reply-To: <123359@nixpkgs.nixlore.dev>
References: <123359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123359#issuecomment-842295922
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123359` at 820080c8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- quicksynergy
- synergy
- synergyWithoutGUI

--------

Result of `nixpkgs-review pr 123359` at 820080c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- quicksynergy
- synergy
- synergyWithoutGUI

  4 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/synergy/default.nix:64:5:
```
   |
64 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/synergy/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchpatch, fetchFromGitHub, cmake, openssl, qttools
  |                ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/synergy/default.nix:41:3:
```
   |
41 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/misc/synergy/default.nix:59:3:
```
   |
59 |   checkPhase = "bin/unittests";
   |   ^
```
