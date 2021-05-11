From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use fetchFromGitHub when possible
Date: Tue, 11 May 2021 14:33:47 +0000
Message-ID: <122582.c838585110@nixpkgs.nixlore.dev>
In-Reply-To: <122582@nixpkgs.nixlore.dev>
References: <122582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122582#issuecomment-838585110
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122582` at 8afcac01 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- diod <https://gist.github.com/effc545807632830a7b30d3e9fca0183>

  9 packages built successfully:

- axel
- bin_replace_string
- duply
- matterbridge
- mdbtools
- peek
- stockfish
- txt2man
- uchess

  14 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/stockfish/default.nix:62:5:
```
   |
62 |     license = licenses.gpl2;
   |     ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/misc/txt2man/default.nix:18:3:
```
   |
18 |   patchPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/misc/txt2man/default.nix:32:3:
```
   |
32 |   checkPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '(uname' doesn't match anything in file 'bookman'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '(date' doesn't match anything in file 'src2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'expand' doesn't match anything in file 'src2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '(date' doesn't match anything in file 'txt2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/txt2man/default.nix:41:5:
```
   |
41 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'gawk' doesn't match anything in file 'src2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'expand' doesn't match anything in file 'bookman'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'gawk' doesn't match anything in file 'bookman'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '(date' doesn't match anything in file 'bookman'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '=cat' doesn't match anything in file 'src2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '(uname' doesn't match anything in file 'src2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122582` at 8afcac01 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- diod <https://gist.github.com/e2fbb9f7e8d829a0fd93100a8f8e3be9>

  11 packages built successfully:

- axel
- bin_replace_string
- check-wmiplus
- duply
- matterbridge
- mdbtools
- peek
- stockfish
- txt2man
- uchess
- wiki-js

  14 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/stockfish/default.nix:62:5:
```
   |
62 |     license = licenses.gpl2;
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'expand' doesn't match anything in file 'bookman'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/txt2man/default.nix:41:5:
```
   |
41 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '(uname' doesn't match anything in file 'bookman'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/misc/txt2man/default.nix:32:3:
```
   |
32 |   checkPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'gawk' doesn't match anything in file 'src2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '(date' doesn't match anything in file 'txt2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '(uname' doesn't match anything in file 'src2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/misc/txt2man/default.nix:18:3:
```
   |
18 |   patchPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '(date' doesn't match anything in file 'src2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'expand' doesn't match anything in file 'src2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '=cat' doesn't match anything in file 'src2man'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'gawk' doesn't match anything in file 'bookman'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '(date' doesn't match anything in file 'bookman'
Near pkgs/tools/misc/txt2man/default.nix:39:0:
```
   |
39 |     description = "Convert flat ASCII text to man page format";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
