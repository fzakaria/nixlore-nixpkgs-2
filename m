From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 7-rc-2 -> 7, bumping latest 6.8.3 -> 7
Date: Tue, 13 Apr 2021 19:55:41 +0000
Message-ID: <119352.c819012585@nixpkgs.nixlore.dev>
In-Reply-To: <119352@nixpkgs.nixlore.dev>
References: <119352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119352#issuecomment-819012585
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119352` at da62033a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- impressive

  5 packages failed to build:

- frostwire <https://gist.github.com/0e231fc086592d388f20eef5dbc53933>
- ma1sd <https://gist.github.com/9e41f5d4a5ef65131f2d5da94b591e8c>
- mxisd <https://gist.github.com/a817368fa448eb4ff3d4513f0d953c97>
- scenebuilder <https://gist.github.com/e5090b647c72fa9cca2b8963a1671fd4>
- shattered-pixel-dungeon <https://gist.github.com/d6ef3d98e42199c3726596a00466e243>

  5 packages built successfully:

- gradle (gradle_7)
- gscan2pdf
- jadx
- pdftk
- scenic-view

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/build-managers/gradle/default.nix:48:5:
```
   |
48 |     meta = {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/gradle/default.nix:18:5:
```
   |
18 |     installPhase = ''
   |     ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/tools/build-managers/gradle/default.nix:29:5:
```
   |
29 |     fixupPhase = if (!stdenv.isLinux) then ":" else
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119352` at da62033a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- impressive

  4 packages failed to build:

- ma1sd <https://gist.github.com/a5f66fe38e4eff0b63f72e7c9734e335>
- mxisd <https://gist.github.com/aec934657b81d91b28c6758e7e4c111f>
- scenebuilder <https://gist.github.com/be80b89e54f710a4a998c3e7332bf30a>
- shattered-pixel-dungeon <https://gist.github.com/f90408c09c6c4d4e5ccb7e07397828b9>

  5 packages built successfully:

- gradle (gradle_7)
- gscan2pdf
- jadx
- pdftk
- scenic-view

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
