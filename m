From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fzf-fish: 5.6 -> 7.3
Date: Thu, 09 Sep 2021 03:49:20 +0000
Message-ID: <137153.c915739295@nixpkgs.nixlore.dev>
In-Reply-To: <137153@nixpkgs.nixlore.dev>
References: <137153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137153#issuecomment-915739295
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137153` at 3bd4ec4e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fishPlugins.fzf-fish <https://gist.github.com/a012a5fec13144abed5fa46f7f55bcd1>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/shells/fish/plugins/build-fish-plugin.nix:37:10:
```
   |
37 |   inherit unpackPhase configurePhase buildPhase;
   |          ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/shells/fish/plugins/build-fish-plugin.nix:37:10:
```
   |
37 |   inherit unpackPhase configurePhase buildPhase;
   |          ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/shells/fish/plugins/build-fish-plugin.nix:69:3:
```
   |
69 |   checkPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
