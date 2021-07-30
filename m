From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatext:_1.137.2_=E2=86=92_1.139.5?=
Date: Fri, 30 Jul 2021 12:08:03 +0000
Message-ID: <132063.c889848855@nixpkgs.nixlore.dev>
In-Reply-To: <132063@nixpkgs.nixlore.dev>
References: <132063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132063#issuecomment-889848855
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132063` at bc6789fd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cudatext (cudatext-qt)
- cudatext-gtk

--------

Result of `nixpkgs-review pr 132063` at bc6789fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
