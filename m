From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan2: 2.18.0 -> 2.18.1, add patch for CVE-2021-40529
Date: Wed, 08 Sep 2021 01:41:18 +0000
Message-ID: <137041.c914793816@nixpkgs.nixlore.dev>
In-Reply-To: <137041@nixpkgs.nixlore.dev>
References: <137041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137041#issuecomment-914793816
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137041` at 785fa836 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- neopg <https://gist.github.com/99072c9a37e148014be4dbe72c151510>

  1 package skipped due to time constraints:

- kea

  6 packages built successfully:

- biboumi
- botan2
- corectrl
- monotone
- rnp
- softhsm

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137041` at 785fa836 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- neopg <https://gist.github.com/371a68a5dd9a3a4190be0a214af3ebb2>
- tlspool <https://gist.github.com/71bdd79a79489186e3c1e445da0c87d1>

  1 package skipped due to time constraints:

- kea

  6 packages built successfully:

- biboumi
- botan2
- corectrl
- monotone
- rnp
- softhsm

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/development/libraries/botan/generic.nix:32:3:
```
   |
32 |   configurePhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
