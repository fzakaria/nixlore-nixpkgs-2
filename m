From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update vscode extensions
Date: Fri, 16 Jul 2021 19:38:48 +0000
Message-ID: <130355.c881674944@nixpkgs.nixlore.dev>
In-Reply-To: <130355@nixpkgs.nixlore.dev>
References: <130355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130355#issuecomment-881674944
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130355` at 23a150f8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- vscode-extensions.bradlc.vscode-tailwindcss
- vscode-extensions.coenraads.bracket-pair-colorizer-2
- vscode-extensions.emmanuelbeziat.vscode-great-icons
- vscode-extensions.esbenp.prettier-vscode
- vscode-extensions.jock.svg
- vscode-extensions.kahole.magit
- vscode-extensions.serayuzgur.crates
- vscode-extensions.svelte.svelte-vscode
- vscode-extensions.timonwong.shellcheck
- vscode-extensions.vscodevim.vim

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vscode-extensions/vscode-utils.nix:21:12:
```
   |
21 |     inherit configurePhase buildPhase dontPatchELF dontStrip;
   |            ^
```
- warning: unused-argument

Unused argument: `buildEnv`.
Near pkgs/misc/vscode-extensions/default.nix:1:16:
```
  |
1 | { config, lib, buildEnv, callPackage, vscode-utils, asciidoctor, nodePackages, jdk, llvmPackages_8, nixpkgs-fmt, jq, shellcheck }:
  |                ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vscode-extensions/vscode-utils.nix:21:12:
```
   |
21 |     inherit configurePhase buildPhase dontPatchELF dontStrip;
   |            ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/vscode-extensions/vscode-utils.nix:25:5:
```
   |
25 |     buildInputs = [ unzip ] ++ buildInputs;
   |     ^
```
