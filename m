From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: run using the default jre
Date: Sun, 21 Feb 2021 15:23:14 +0000
Message-ID: <113914.c782874997@nixpkgs.nixlore.dev>
In-Reply-To: <113914@nixpkgs.nixlore.dev>
References: <113914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113914#issuecomment-782874997
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113914` at a9bb5895 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- sweethome3d.application <https://gist.github.com/fbe35e628953b18e2c15f6b7b8c08c9a>
- sweethome3d.furniture-editor <https://gist.github.com/fe090fb193f772ca79afe4136fc2a8de>
- sweethome3d.textures-editor <https://gist.github.com/e401902681e98a92c92193e8f0ed61ad>

  7 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/sweethome3d/default.nix:54:5:
```
   |
54 |     buildPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/sweethome3d/editors.nix:45:5:
```
   |
45 |     buildPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/sweethome3d/default.nix:61:5:
```
   |
61 |     installPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/sweethome3d/editors.nix:49:5:
```
   |
49 |     installPhase = ''
   |     ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/misc/sweethome3d/default.nix:45:5:
```
   |
45 |     patchPhase = ''
   |     ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/misc/sweethome3d/editors.nix:40:5:
```
   |
40 |     patchPhase = ''
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/sweethome3d/editors.nix:64:14:
```
   |
64 |       inherit license;
   |              ^
```
