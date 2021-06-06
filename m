From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker: 20.10.6 -> 20.10.7
Date: Sun, 06 Jun 2021 13:43:58 +0000
Message-ID: <125946.c855401933@nixpkgs.nixlore.dev>
In-Reply-To: <125946@nixpkgs.nixlore.dev>
References: <125946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125946#issuecomment-855401933
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125946` at 327b3ffd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-client
- docker-gc
- fn-cli
- grype
- nixos-install-tools
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

--------

Result of `nixpkgs-review pr 125946` at 327b3ffd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- charliecloud
- docker (docker-edge ,docker_20_10)
- docker-client
- docker-gc
- fn-cli
- grype
- nixos-install-tools
- nvidia-docker
- out-of-tree
- pipework
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-packages/generic/default.nix:219:5:
```
    |
219 |     installPhase = args.installPhase or ''
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-packages/generic/default.nix:141:5:
```
    |
141 |     buildPhase = args.buildPhase or ''
    |     ^
```
