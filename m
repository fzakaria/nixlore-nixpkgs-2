From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: move makeWrapper to nativeBuildInputs
Date: Mon, 12 Apr 2021 17:25:03 +0000
Message-ID: <119242.c817989411@nixpkgs.nixlore.dev>
In-Reply-To: <119242@nixpkgs.nixlore.dev>
References: <119242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119242#issuecomment-817989411
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119242` at b126d543 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dydisnix <https://gist.github.com/594582467cff2301169299b5e3c0b9e5>

  11 packages built successfully:

- charliecloud
- disnix
- disnixos
- docker (docker-edge ,docker_20_10)
- docker-gc
- dysnomia
- grype
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119242` at b126d543 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dydisnix <https://gist.github.com/a1e378b813eb35451a9042a55722c004>

  12 packages built successfully:

- charliecloud
- disnix
- disnixos
- docker (docker-edge ,docker_20_10)
- docker-gc
- dysnomia
- grype
- nvidia-docker
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-packages/generic/default.nix:138:5:
```
    |
138 |     buildPhase = args.buildPhase or ''
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-packages/generic/default.nix:216:5:
```
    |
216 |     installPhase = args.installPhase or ''
    |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/virtualization/docker/default.nix:13:34:
```
   |
13 |       , stdenv, fetchFromGitHub, fetchpatch, buildGoPackage
   |                                  ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
