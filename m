From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 7.0-rc-2 -> 7.0
Date: Wed, 14 Apr 2021 11:36:41 +0000
Message-ID: <119409.c819450595@nixpkgs.nixlore.dev>
In-Reply-To: <119409@nixpkgs.nixlore.dev>
References: <119409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119409#issuecomment-819450595
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119409` at 292285d4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- impressive

  5 packages failed to build:

- frostwire <https://gist.github.com/e726b3cfa7f5dca3742c43130632b965>
- ma1sd <https://gist.github.com/923ad8f8592992985420d05ff32a7bf6>
- mxisd <https://gist.github.com/db371625030a181e86bc289f52d4b98b>
- scenebuilder <https://gist.github.com/856b7b2446c1c93ab7cfb732a3026a8e>
- shattered-pixel-dungeon <https://gist.github.com/ad58302e1346e7f02c120059c6284bd5>

  5 packages built successfully:

- gradle (gradle_7)
- gscan2pdf
- jadx
- pdftk
- scenic-view

  3 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/tools/build-managers/gradle/default.nix:29:5:
```
   |
29 |     fixupPhase = if (!stdenv.isLinux) then ":" else
   |     ^
```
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
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119409` at 292285d4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- impressive

  4 packages failed to build:

- ma1sd <https://gist.github.com/4ba48d7bada025e1933e365dbcf820a5>
- mxisd <https://gist.github.com/a808c8f18ff2bb7b353aa7df16a2063d>
- scenebuilder <https://gist.github.com/dca82ef72181bb0a430b8e457e0b30d3>
- shattered-pixel-dungeon <https://gist.github.com/74bbefc0c47c48d3d63613b1f494486a>

  5 packages built successfully:

- gradle (gradle_7)
- gscan2pdf
- jadx
- pdftk
- scenic-view

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
