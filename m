From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spiped: 1.5.0 -> 1.6.1
Date: Sat, 08 May 2021 20:40:22 +0000
Message-ID: <122237.c835504262@nixpkgs.nixlore.dev>
In-Reply-To: <122237@nixpkgs.nixlore.dev>
References: <122237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122237#issuecomment-835504262
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122237` at 7e419992 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- spiped <https://gist.github.com/f22af68cffb3e96a74454f5a207aaebf>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/spiped/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/spiped/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122237` at 7e419992 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- spiped <https://gist.github.com/cc4c4bb147d59f265cfee9257da23976>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122237` at e6ed1aca run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.hg-evolve
- python39Packages.hg-evolve
