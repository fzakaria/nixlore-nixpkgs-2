From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Wed, 14 Apr 2021 19:56:39 +0000
Message-ID: <119452.c819792310@nixpkgs.nixlore.dev>
In-Reply-To: <119452@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#issuecomment-819792310
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119452` at 8e3c0326 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  3 packages built successfully:

- lfe (lfe_1_3)
- rebar3
- relxExe

--------

Result of `nixpkgs-review pr 119452` at 8e3c0326 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lfe_1_2

  3 packages built successfully:

- lfe (lfe_1_3)
- rebar3
- relxExe

  5 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:41:5:
```
   |
41 |     buildPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/rebar3/default.nix:45:5:
```
   |
45 |     installPhase = ''
   |     ^
```
- warning: unused-argument

Unused argument: `bash`.
Near pkgs/development/tools/build-managers/rebar3/default.nix:2:65:
```
  |
2 | , coreutils, git, gnused, nix, tree, writeScript, writeTextDir, bash, p7zip
  |                                                                 ^
```
- warning: unused-argument

Unused argument: `writeTextDir`.
Near pkgs/development/tools/build-managers/rebar3/default.nix:2:51:
```
  |
2 | , coreutils, git, gnused, nix, tree, writeScript, writeTextDir, bash, p7zip
  |                                                   ^
```
- warning: unused-argument

Unused argument: `writeShellScriptBin`.
Near pkgs/development/tools/build-managers/rebar3/default.nix:3:16:
```
  |
3 | , makeWrapper, writeShellScriptBin }:
  |                ^
```
