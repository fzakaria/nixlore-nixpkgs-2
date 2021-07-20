From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] jetbrains: updates
Date: Tue, 20 Jul 2021 08:24:31 +0000
Message-ID: <130726.c883202079@nixpkgs.nixlore.dev>
In-Reply-To: <130726@nixpkgs.nixlore.dev>
References: <130726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130726#issuecomment-883202079
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130726` at 5b591409 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- jetbrains.idea-community
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.pycharm-community
- jetbrains.pycharm-professional

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/jetbrains/default.nix:170:9:
```
    |
170 |         maintainers = with maintainers; [ ];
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
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/jetbrains/common.nix:64:3:
```
   |
64 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130726` at 5b591409 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- jetbrains.phpstorm <https://gist.github.com/4a9abf2287d4524363854e4311f66a8b>
- jetbrains.pycharm-community <https://gist.github.com/1adce277dbeb034456b943f5ce67ccdd>
- jetbrains.pycharm-professional <https://gist.github.com/e932c2b31ba33ee409411aaea6057a7d>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
