From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20180827 -> unstable-2021-02-15, fix noweb and nawk cross-complation
Date: Sun, 28 Feb 2021 13:24:13 +0000
Message-ID: <114657.c787451731@nixpkgs.nixlore.dev>
In-Reply-To: <114657@nixpkgs.nixlore.dev>
References: <114657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114657#issuecomment-787451731
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114657` at 37214f27 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- nawk <https://gist.github.com/b9449397956f8455fbe50389e7e7d4d7>
- noweb <https://gist.github.com/00c37cd33698a48f4e533a5af5325881>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/literate-programming/noweb/default.nix:14:15:
```
   |
14 |   patches = [ ./no-FAQ.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/nawk/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `targetPackages`.
Near pkgs/development/tools/literate-programming/noweb/default.nix:1:64:
```
  |
1 | { lib, stdenv, fetchFromGitHub, nawk, groff, icon-lang ? null, targetPackages }:
  |                                                                ^
```
--------

Result of `nixpkgs-review pr 114657` at 37214f27 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- nawk <https://gist.github.com/0ea8e354fcf71a4f2194a625e928199c>
- noweb <https://gist.github.com/6eef4a2d0c861df4a6f2a508b4bf79f5>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/literate-programming/noweb/default.nix:14:15:
```
   |
14 |   patches = [ ./no-FAQ.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/nawk/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `targetPackages`.
Near pkgs/development/tools/literate-programming/noweb/default.nix:1:64:
```
  |
1 | { lib, stdenv, fetchFromGitHub, nawk, groff, icon-lang ? null, targetPackages }:
  |                                                                ^
```
