From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix runtime linking
Date: Tue, 25 May 2021 22:54:53 +0000
Message-ID: <124425.c848321223@nixpkgs.nixlore.dev>
In-Reply-To: <124425@nixpkgs.nixlore.dev>
References: <124425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124425#issuecomment-848321223
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124425` at d9dd6c6a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- discord <https://gist.github.com/67137e93c935079a9d05eeaeedf4a899>
- discord-canary <https://gist.github.com/2c7cda83e442ddd7fae1ef5236f145ff>
- discord-ptb <https://gist.github.com/9203fa30281d9d47cbffde1dd5e4131c>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/discord/base.nix:40:3:
```
   |
40 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
