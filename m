From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build omnisharp-roslyn from source
Date: Thu, 10 Jun 2021 15:42:56 +0000
Message-ID: <126487.c858731883@nixpkgs.nixlore.dev>
In-Reply-To: <126487@nixpkgs.nixlore.dev>
References: <126487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126487#issuecomment-858731883
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126487` at c5b11e2e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- omnisharp-roslyn

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/omnisharp-roslyn/default.nix:88:3:
```
   |
88 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 126487` at c5b11e2e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- omnisharp-roslyn <https://gist.github.com/dab681ec6aefad51ee686bdfc0236900>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/omnisharp-roslyn/default.nix:88:3:
```
   |
88 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
