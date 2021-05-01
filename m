From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: update
Date: Sat, 01 May 2021 19:28:25 +0000
Message-ID: <121421.c830682377@nixpkgs.nixlore.dev>
In-Reply-To: <121421@nixpkgs.nixlore.dev>
References: <121421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121421#issuecomment-830682377
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121421` at 4c91aa7b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- jetbrains.clion <https://gist.github.com/1af5324c981257f190623399e8c1b66f>
- jetbrains.datagrip <https://gist.github.com/7fe2b5f9ce3d79281fd2d12b95863ec5>
- jetbrains.goland <https://gist.github.com/72edb5b6e2deedbc5ab03c261b7bd682>
- jetbrains.phpstorm <https://gist.github.com/8a039e059e9353671bc11102cce0863a>
- jetbrains.pycharm-community <https://gist.github.com/6fd52f0b3e1205903bd21f29eaf99abc>
- jetbrains.pycharm-professional <https://gist.github.com/be525fe24e63d3594d9e069fbcc40f15>
- jetbrains.rider <https://gist.github.com/b728503d1bd47ea1dc417a26db785419>
- jetbrains.ruby-mine <https://gist.github.com/b61d11bb131dcfedf099b5a89c14a86e>
- jetbrains.webstorm <https://gist.github.com/9320ced80f3feece715f6143c8155c09>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121421` at 4c91aa7b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.goland
- jetbrains.idea-community
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.pycharm-community
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.webstorm

  4 suggestions:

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
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/jetbrains/common.nix:64:3:
```
   |
64 |   installPhase = ''
   |   ^
```
