From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 7.1 -> 7.1.1
Date: Wed, 04 Aug 2021 19:24:24 +0000
Message-ID: <132680.c892913348@nixpkgs.nixlore.dev>
In-Reply-To: <132680@nixpkgs.nixlore.dev>
References: <132680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132680#issuecomment-892913348
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132680` at 59091b77 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- impressive

  7 packages built successfully:

- diffoscope
- gradle (gradle_7)
- gscan2pdf
- jadx
- pdfchain
- pdftk
- scenic-view

  3 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/tools/build-managers/gradle/default.nix:30:5:
```
   |
30 |     fixupPhase = if (!stdenv.isLinux) then ":" else
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/build-managers/gradle/default.nix:50:5:
```
   |
50 |     meta = {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/gradle/default.nix:19:5:
```
   |
19 |     installPhase = ''
   |     ^
```
--------

Result of `nixpkgs-review pr 132680` at 59091b77 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- impressive

  6 packages built successfully:

- gradle (gradle_7)
- gscan2pdf
- jadx
- pdfchain
- pdftk
- scenic-view
