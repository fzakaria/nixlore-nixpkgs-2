From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Thu, 13 May 2021 14:21:45 +0000
Message-ID: <122828.c840595020@nixpkgs.nixlore.dev>
In-Reply-To: <122828@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#issuecomment-840595020
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122828` at 66295804 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- openmodelica.omcompiler <https://gist.github.com/f83e488110d6e192921e111bcfc61c2f>
- openmodelica.omedit <https://gist.github.com/92d6f9e63d365cce37af39d07cd04b2e>
- openmodelica.omlibrary <https://gist.github.com/46f23b6b3c58e37f0f0b4380b7a1eb3d>
- openmodelica.omparser <https://gist.github.com/abe6108e4aca369e8cdb284432493300>
- openmodelica.omplot <https://gist.github.com/f2843c962cbf131030920792688d1d0c>
- openmodelica.omsimulator <https://gist.github.com/e43a83c6b5e7477577b7817b0093d051>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122828` at 66295804 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- openmodelica.combined
- openmodelica.omcompiler
- openmodelica.omedit
- openmodelica.omlibrary
- openmodelica.omparser
- openmodelica.omplot
- openmodelica.omsimulator

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/science/misc/openmodelica/mkderivation/default.nix:91:10:
```
   |
91 |   inherit configureFlags configurePhase;
   |          ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/misc/openmodelica/mkderivation/default.nix:110:5:
```
    |
110 |     license     = licenses.gpl3;
    |     ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/science/misc/openmodelica/mkderivation/default.nix:89:10:
```
   |
89 |   inherit patchPhase;
   |          ^
```
