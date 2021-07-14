From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Wed, 14 Jul 2021 17:40:58 +0000
Message-ID: <130196.c880084635@nixpkgs.nixlore.dev>
In-Reply-To: <130196@nixpkgs.nixlore.dev>
References: <130196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130196#issuecomment-880084635
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130196` at 70238dd2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- direnv
- edid-generator
- grml-zsh-config
- passExtensions.pass-tomb
- tomb
- zsh
- zsh-autosuggestions
- zsh-powerlevel10k
- zsh-syntax-highlighting
- zthrottle

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/edid-generator/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/tools/misc/edid-generator/default.nix:27:3:
```
   |
27 |   configurePhase = (lib.concatMapStringsSep "\n" (m: "echo \"${m}\" | ./modeline2edid -") modelines);
   |   ^
```
--------

Result of `nixpkgs-review pr 130196` at 70238dd2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- aliceml <https://gist.github.com/4f92341534b98e7e0b9ac3a9f0b17489>

  13 packages built successfully:

- direnv
- edid-generator
- gitstatus
- grml-zsh-config
- passExtensions.pass-tomb
- timedoctor
- tomb
- vimPlugins.direnv-vim
- zsh
- zsh-autosuggestions
- zsh-powerlevel10k
- zsh-syntax-highlighting
- zthrottle

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/tools/misc/edid-generator/default.nix:27:3:
```
   |
27 |   configurePhase = (lib.concatMapStringsSep "\n" (m: "echo \"${m}\" | ./modeline2edid -") modelines);
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/edid-generator/default.nix:29:3:
```
   |
29 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
