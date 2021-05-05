From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Disnix update
Date: Wed, 05 May 2021 18:40:23 +0000
Message-ID: <121823.c832920980@nixpkgs.nixlore.dev>
In-Reply-To: <121823@nixpkgs.nixlore.dev>
References: <121823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121823#issuecomment-832920980
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121823` at 14971b1a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dydisnix <https://gist.github.com/ef5fa24d270c9cca4a30f9a6689da1b3>

  4 packages built successfully:

- DisnixWebService
- disnix
- disnixos
- dysnomia

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121823` at 9f120c34 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- DisnixWebService
- disnix
- disnixos
- dydisnix
- dysnomia

  7 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

getopt is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/package-management/disnix/dydisnix/default.nix:15:3:
```
   |
15 |   buildInputs = [ glib libxml2 libxslt getopt nix disnix libiconv gettext ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

getopt is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/package-management/disnix/dysnomia/default.nix:61:3:
```
   |
61 |   buildInputs = [ getopt netcat ]
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

getopt is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/package-management/disnix/default.nix:12:3:
```
   |
12 |   buildInputs = [ glib libxml2 libxslt getopt libintl libiconv dysnomia ];
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/package-management/disnix/DisnixWebService/default.nix:20:3:
```
   |
20 |   installPhase = "ant install";
   |   ^
```
- warning: unused-argument

Unused argument: `gettext`.
Near pkgs/tools/package-management/disnix/default.nix:1:70:
```
  |
1 | { lib, stdenv, fetchurl, pkg-config, glib, libxml2, libxslt, getopt, gettext, dysnomia, libintl, libiconv }:
  |                                                                      ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/package-management/disnix/DisnixWebService/default.nix:19:3:
```
   |
19 |   buildPhase = "ant";
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

getopt is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/package-management/disnix/disnixos/default.nix:12:3:
```
   |
12 |   buildInputs = [ socat dysnomia disnix getopt ];
   |   ^
```
