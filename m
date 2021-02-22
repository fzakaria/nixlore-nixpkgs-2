From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: Factor out version specific attrs
Date: Mon, 22 Feb 2021 07:27:58 +0000
Message-ID: <113796.c783154387@nixpkgs.nixlore.dev>
In-Reply-To: <113796@nixpkgs.nixlore.dev>
References: <113796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113796#issuecomment-783154387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113796` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

11 packages built:

- abseil-cpp (abseil-cpp-20200923)
- abseil-cpp-20200225
- bear
- murmur
- or-tools
- python37Packages.ortools
- python38Packages.ortools
- python39Packages.ortools
- qv2ray
- rippled
- rippled-validator-keys-tool

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

murmur:

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/networking/mumble/default.nix:67:5:
```
   |
67 |     enableParallelBuilding = true;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/mumble/default.nix:31:5:
```
   |
31 |     buildInputs = [ boost protobuf avahi ]
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mumble/default.nix:26:12:
```
   |
26 |       ++ [ ./fix-rnnoise-argument.patch ];
   |            ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `fetchurl`.
Near pkgs/applications/networking/mumble/default.nix:1:16:
```
  |
1 | { lib, stdenv, fetchurl, fetchFromGitHub, fetchpatch, pkg-config, qt5
  |                ^
```
Unused argument: `fetchpatch`.
Near pkgs/applications/networking/mumble/default.nix:1:43:
```
  |
1 | { lib, stdenv, fetchurl, fetchFromGitHub, fetchpatch, pkg-config, qt5
  |                                           ^
```
or-tools:

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/libraries/science/math/or-tools/default.nix:20:3:
```
   |
20 |   configurePhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

qv2ray:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/qv2ray/default.nix:62:5:
```
   |
62 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

rippled:

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/servers/rippled/default.nix:156:3:
```
    |
156 |   checkPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `fetchFromGitHub`.
Near pkgs/servers/rippled/default.nix:1:16:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchgit, fetchurl, runCommand, git, cmake, pkg-config
  |                ^
```
Unused argument: `runCommand`.
Near pkgs/servers/rippled/default.nix:1:53:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchgit, fetchurl, runCommand, git, cmake, pkg-config
  |                                                     ^
```
