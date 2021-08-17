From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minijail: 16 -> 17
Date: Tue, 17 Aug 2021 21:21:08 +0000
Message-ID: <134498.c900639043@nixpkgs.nixlore.dev>
In-Reply-To: <134498@nixpkgs.nixlore.dev>
References: <134498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134498#issuecomment-900639043
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134498` at d327f21b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- crosvm <https://gist.github.com/e11996b53a445e0ae9509e593cedad9e>

  2 packages built successfully:

- minijail
- minijail-tools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134498` at d327f21b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- crosvm
- minijail
- minijail-tools

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/system/minijail/default.nix:40:3:
```
   |
40 |   installPhase = ''
   |   ^
```
