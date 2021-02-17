From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: Init at 2.6.0
Date: Wed, 17 Feb 2021 23:38:05 +0000
Message-ID: <113409.c780925557@nixpkgs.nixlore.dev>
In-Reply-To: <113409@nixpkgs.nixlore.dev>
References: <113409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113409#issuecomment-780925557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113409` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- vscode-extensions.hashicorp.terraform

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

vscode-extensions.hashicorp.terraform:

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/vscode-extensions/vscode-utils.nix:25:5:
```
   |
25 |     buildInputs = [ unzip ] ++ buildInputs;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vscode-extensions/vscode-utils.nix:21:12:
```
   |
21 |     inherit configurePhase buildPhase dontPatchELF dontStrip;
   |            ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vscode-extensions/vscode-utils.nix:21:12:
```
   |
21 |     inherit configurePhase buildPhase dontPatchELF dontStrip;
   |            ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `src`.
Near pkgs/misc/vscode-extensions/vscode-utils.nix:5:5:
```
  |
5 |     src,
  |     ^
```
