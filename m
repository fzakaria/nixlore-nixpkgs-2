From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensons.github.github-vscode-theme: 3.0.0 -> 4.0.2
Date: Fri, 16 Apr 2021 22:36:57 +0000
Message-ID: <119666.c821652635@nixpkgs.nixlore.dev>
In-Reply-To: <119666@nixpkgs.nixlore.dev>
References: <119666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119666#issuecomment-821652635
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119666` at c95c2212 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vscode-extensions.github.github-vscode-theme

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vscode-extensions/vscode-utils.nix:21:12:
```
   |
21 |     inherit configurePhase buildPhase dontPatchELF dontStrip;
   |            ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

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
