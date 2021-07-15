From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.05] docker: 20.10.2 -> 20.10.6
Date: Thu, 15 Jul 2021 18:34:10 +0000
Message-ID: <130289.c880923784@nixpkgs.nixlore.dev>
In-Reply-To: <130289@nixpkgs.nixlore.dev>
References: <130289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130289#issuecomment-880923784
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130289` at ee02d8d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-client
- docker-gc
- grype
- nixos-install-tools
- nvidia-docker
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  2 suggestions:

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
--------

Result of `nixpkgs-review pr 130289` at ee02d8d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-client
- docker-gc
- grype
- nixos-install-tools
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  2 suggestions:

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
