From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symengine: 0.7.0 -> 0.8.1
Date: Tue, 14 Sep 2021 01:16:59 +0000
Message-ID: <137709.c918713512@nixpkgs.nixlore.dev>
In-Reply-To: <137709@nixpkgs.nixlore.dev>
References: <137709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137709#issuecomment-918713512
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137709` at d7c262d0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.symengine <https://gist.github.com/d7ef2b17690a57dab643ad49d17d836a>
- python39Packages.symengine <https://gist.github.com/5d83720a12c2ccaa09e47ccbd99b5671>

  1 package built successfully:

- symengine

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137709` at d7c262d0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.symengine <https://gist.github.com/43cf91516be36bb75a76ab0b910d8c26>
- python39Packages.symengine <https://gist.github.com/bd281b459b5a83d1aaeb7fca94fe804d>

  1 package built successfully:

- symengine

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/symengine/default.nix:35:3:
```
   |
35 |   checkPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
