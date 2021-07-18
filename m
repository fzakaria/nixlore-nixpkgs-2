From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] containerd: 1.5.1 -> 1.5.2
Date: Sun, 18 Jul 2021 22:47:50 +0000
Message-ID: <130579.c882126707@nixpkgs.nixlore.dev>
In-Reply-To: <130579@nixpkgs.nixlore.dev>
References: <130579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130579#issuecomment-882126707
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130579` at c557fc60 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- charliecloud <https://gist.github.com/9fd7e83949a5bb29b84affa9321f8592>
- docker <https://gist.github.com/870f69d51ff5de51bfd355b4828b83bc> (docker-edge ,docker_20_10)
- docker-gc <https://gist.github.com/1bd7626af1b4317cd49e59b3636f153d>
- grype <https://gist.github.com/d4571214f5cbe5b961b85e680113e239>
- ignite <https://gist.github.com/5452a9a57afc8b70ee3546c00eb67e57>
- out-of-tree <https://gist.github.com/b73577ff76dd7b8c4993764317bed0fc>
- pipework <https://gist.github.com/2f6fc884b24daa9ed2bd6b680d5949ca>
- python38Packages.jupyter-repo2docker <https://gist.github.com/cf9b74420515829d85dbbce26e3d73f9>
- python39Packages.jupyter-repo2docker <https://gist.github.com/a593ad1bd3ed882c3dcf303763ca2b08>

  7 packages built successfully:

- buildah
- containerd
- cri-o
- hercules-ci-agent
- k3s
- podman
- runc

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130579` at c557fc60 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- charliecloud <https://gist.github.com/21eb66dea33cbd845f4c85e01e45e130>
- docker <https://gist.github.com/f0321b9a3c56d0f6a6848f66cea03709> (docker-edge ,docker_20_10)
- docker-gc <https://gist.github.com/6c8cd37f98dde276e80dcf752a3a5658>
- grype <https://gist.github.com/2dbc27a603f909844ff1a5e1d5479fa2>
- nvidia-docker <https://gist.github.com/48440afcbbe9bc0f1c58d74ccfa4dbd1>
- out-of-tree <https://gist.github.com/96a7a92480e4f56d19b34f0c0541ce7b>
- pipework <https://gist.github.com/8d14c41a9d33a9c72392595625635632>
- python38Packages.jupyter-repo2docker <https://gist.github.com/eee8ce94b2cdd85d43b5107f0079d8d8>
- python39Packages.jupyter-repo2docker <https://gist.github.com/0ccfe3795c86e7009615da3266fef38f>

  9 packages built successfully:

- buildah
- containerd
- cri-o
- hercules-ci-agent
- ignite
- k3s
- nvidia-podman
- podman
- runc

  3 suggestions:

- warning: unused-argument

Unused argument: `apparmor-parser`.
Near pkgs/applications/virtualization/runc/default.nix:9:3:
```
  |
9 | , apparmor-parser
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-modules/generic/default.nix:220:5:
```
    |
220 |     installPhase = args.installPhase or ''
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild`.

Near pkgs/development/go-modules/generic/default.nix:145:5:
```
    |
145 |     buildPhase = args.buildPhase or ''
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
