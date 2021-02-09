From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatext:_1.122.3_=E2=86=92_1.129.3?=
Date: Tue, 09 Feb 2021 10:24:22 +0000
Message-ID: <112497.c775833006@nixpkgs.nixlore.dev>
In-Reply-To: <112497@nixpkgs.nixlore.dev>
References: <112497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112497#issuecomment-775833006
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112497` at 1b99d37f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- cudatext <https://gist.github.com/9d17a9bca1b3fa8d7e3a58219f7c7827> (cudatext-qt)
- cudatext-gtk <https://gist.github.com/e0968820312bf71068d99d36a97bc693>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/cudatext/default.nix:68:3:
```
   |
68 |   buildPhase = lib.concatStringsSep "\n" (lib.mapAttrsToList (name: dep: ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/cudatext/default.nix:85:3:
```
   |
85 |   installPhase = ''
   |   ^
```
