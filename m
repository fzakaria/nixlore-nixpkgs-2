From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] git-sync: Wrap both binaries
Date: Sat, 24 Jul 2021 06:04:25 +0000
Message-ID: <131212.c886006008@nixpkgs.nixlore.dev>
In-Reply-To: <131212@nixpkgs.nixlore.dev>
References: <131212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131212#issuecomment-886006008
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131212` at f773c85c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- git-sync <https://gist.github.com/5b66a981c34968b6976f640e24782441>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/git-and-tools/git-sync/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131212` at f773c85c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- git-sync <https://gist.github.com/0f3f4fbc41b0c2f5082f1a14b7cd4fd7>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/git-and-tools/git-sync/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
