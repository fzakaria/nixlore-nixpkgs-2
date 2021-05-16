From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker: 20.10.2 -> 20.10.6
Date: Sun, 16 May 2021 21:18:37 +0000
Message-ID: <123291.c841879203@nixpkgs.nixlore.dev>
In-Reply-To: <123291@nixpkgs.nixlore.dev>
References: <123291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123291#issuecomment-841879203
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123291` at 3620b33d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-gc
- grype
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

--------

Result of `nixpkgs-review pr 123291` at 3620b33d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-gc
- grype
- nvidia-docker
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/virtualization/docker/default.nix:13:34:
```
   |
13 |       , stdenv, fetchFromGitHub, fetchpatch, buildGoPackage
   |                                  ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-packages/generic/default.nix:216:5:
```
    |
216 |     installPhase = args.installPhase or ''
    |     ^
```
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

Near pkgs/development/go-packages/generic/default.nix:138:5:
```
    |
138 |     buildPhase = args.buildPhase or ''
    |     ^
```
