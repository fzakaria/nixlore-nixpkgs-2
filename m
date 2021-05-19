From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containerd: 1.5.1 -> 1.5.2, use buildGoModule
Date: Wed, 19 May 2021 23:23:56 +0000
Message-ID: <123741.c844562837@nixpkgs.nixlore.dev>
In-Reply-To: <123741@nixpkgs.nixlore.dev>
References: <123741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123741#issuecomment-844562837
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123741` at 0ae56157 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- charliecloud
- containerd
- docker (docker-edge ,docker_20_10)
- docker-gc
- grype
- ignite
- nvidia-docker
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker
- tests.trivial

  7 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/docker/default.nix:126:5:
```
    |
126 |     name = "docker-${version}";
    |     ^
```
Near pkgs/applications/virtualization/docker/default.nix:124:12:
```
    |
124 |     inherit version rev;
    |            ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-modules/generic/default.nix:145:5:
```
    |
145 |     buildPhase = args.buildPhase or ''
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
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-modules/generic/default.nix:220:5:
```
    |
220 |     installPhase = args.installPhase or ''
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
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-packages/generic/default.nix:138:5:
```
    |
138 |     buildPhase = args.buildPhase or ''
    |     ^
```
- warning: unused-argument

Unused argument: `containerd`.
Near pkgs/applications/virtualization/docker/default.nix:15:24:
```
   |
15 |       , go-md2man, go, containerd, runc, docker-proxy, tini, libtool
   |                        ^
```
--------

Result of `nixpkgs-review pr 123741` at 0ae56157 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ignite <https://gist.github.com/a67df299004ee4fc9baa948e9d1c82b5>

  1 package built successfully:

- containerd

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
