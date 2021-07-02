From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: updates
Date: Fri, 02 Jul 2021 02:32:01 +0000
Message-ID: <128879.c872668255@nixpkgs.nixlore.dev>
In-Reply-To: <128879@nixpkgs.nixlore.dev>
References: <128879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128879#issuecomment-872668255
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128879` at 41b86910 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- jetbrains.datagrip <https://gist.github.com/e42deb9ae6d6f1157a342b08d5f395cf>
- jetbrains.goland <https://gist.github.com/114c2bb9a8d8b4bef57b6692d3031315>
- jetbrains.phpstorm <https://gist.github.com/47143b4c67802882f04d7918aab78c91>
- jetbrains.pycharm-community <https://gist.github.com/3b92f95f20e788564a18156fb4b61f3a>
- jetbrains.pycharm-professional <https://gist.github.com/c13863c018baf06c16964e120b7239c0>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128879` at 41b86910 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- jetbrains.datagrip
- jetbrains.goland
- jetbrains.idea-community
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.pycharm-community
- jetbrains.pycharm-professional

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/jetbrains/default.nix:66:9:
```
   |
66 |         maintainers = with maintainers; [ ];
   |         ^
```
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

Near pkgs/applications/editors/jetbrains/common.nix:41:3:
```
   |
41 |   patchPhase = lib.optionalString (!stdenv.isDarwin) ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/jetbrains/common.nix:66:3:
```
   |
66 |   installPhase = ''
   |   ^
```
