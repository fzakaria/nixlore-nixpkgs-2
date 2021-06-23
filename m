From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] all Jetbrains products: update to latest version
Date: Wed, 23 Jun 2021 09:39:44 +0000
Message-ID: <127877.c866688982@nixpkgs.nixlore.dev>
In-Reply-To: <127877@nixpkgs.nixlore.dev>
References: <127877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127877#issuecomment-866688982
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127877` at d70ec738 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community
- jetbrains.pycharm-professional
- jetbrains.ruby-mine

  3 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/editors/jetbrains/common.nix:39:3:
```
   |
39 |   patchPhase = lib.optionalString (!stdenv.isDarwin) ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/jetbrains/default.nix:170:9:
```
    |
170 |         maintainers = with maintainers; [ ];
    |         ^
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

Result of `nixpkgs-review pr 127877` at d70ec738 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- jetbrains.mps <https://gist.github.com/de3f57f37c2f7cee6a8c0e42a0b04f32>
- jetbrains.phpstorm <https://gist.github.com/31f16e7e5626b821c37ea06c78809970>
- jetbrains.pycharm-community <https://gist.github.com/3c0a70e0c603a3b35618e4a40251a8af>
- jetbrains.pycharm-professional <https://gist.github.com/c306fce0d3492c7484c9daaad7282359>
- jetbrains.ruby-mine <https://gist.github.com/5d6f41025af03d4c356117eece2033e9>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
