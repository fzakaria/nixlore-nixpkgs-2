From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: Bump GolLand and Datagrip
Date: Sat, 26 Jun 2021 16:21:33 +0000
Message-ID: <128191.c869025393@nixpkgs.nixlore.dev>
In-Reply-To: <128191@nixpkgs.nixlore.dev>
References: <128191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128191#issuecomment-869025393
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128191` at 708abd52 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- jetbrains.clion <https://gist.github.com/0f67ab42b85ed33d18077ffad552c4d1>
- jetbrains.datagrip <https://gist.github.com/bf344cbf113e29da94826c6b374d9a27>
- jetbrains.goland <https://gist.github.com/11ab322d945a26f13601e4db420fc945>
- jetbrains.rider <https://gist.github.com/d784e2bad368837ad26844f465dd919f>
- jetbrains.webstorm <https://gist.github.com/59346a0afb3880acf6a190d2a33cee3a>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128191` at 708abd52 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.goland
- jetbrains.idea-community
- jetbrains.idea-ultimate
- jetbrains.rider
- jetbrains.webstorm

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/jetbrains/common.nix:64:3:
```
   |
64 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/jetbrains/default.nix:66:9:
```
   |
66 |         maintainers = with maintainers; [ ];
   |         ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/editors/jetbrains/common.nix:39:3:
```
   |
39 |   patchPhase = lib.optionalString (!stdenv.isDarwin) ''
   |   ^
```
