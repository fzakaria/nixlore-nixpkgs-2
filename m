From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copper: 4.4 -> 4.5
Date: Thu, 13 May 2021 15:19:19 +0000
Message-ID: <122842.c840633222@nixpkgs.nixlore.dev>
In-Reply-To: <122842@nixpkgs.nixlore.dev>
References: <122842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122842#issuecomment-840633222
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122842` at 19c1af43 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- code-browser-gtk <https://gist.github.com/3b8c7ce2f33b2383c14634dc139ea4d0>
- code-browser-qt <https://gist.github.com/222766867c6ed26f159d761cd17b5a6f>

  1 package built successfully:

- copper

  4 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '-s scripts/' doesn't match anything in file 'Makefile'
Near pkgs/development/compilers/copper/default.nix:29:0:
```
   |
29 |     description = "Simple imperative language, statically typed with type inference and genericity";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/copper/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/copper/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/copper/default.nix:21:3:
```
   |
21 |   buildPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
