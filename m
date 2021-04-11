From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatext:_1.129.3_=E2=86=92_1.131.0?=
Date: Sun, 11 Apr 2021 19:47:42 +0000
Message-ID: <119183.c817362237@nixpkgs.nixlore.dev>
In-Reply-To: <119183@nixpkgs.nixlore.dev>
References: <119183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119183#issuecomment-817362237
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119183` at 620137af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cudatext (cudatext-qt)
- cudatext-gtk

--------

Result of `nixpkgs-review pr 119183` at 620137af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cudatext (cudatext-qt)
- cudatext-gtk

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/cudatext/default.nix:85:3:
```
   |
85 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/cudatext/default.nix:68:3:
```
   |
68 |   buildPhase = lib.concatStringsSep "\n" (lib.mapAttrsToList (name: dep: ''
   |   ^
```
