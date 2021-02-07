From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Add_'extraLdPath'_option_to_JetBrains_products_?= =?utf-8?q?&_Fix_JDK_download_fea=E2=80=A6?=
Date: Sun, 07 Feb 2021 08:24:15 +0000
Message-ID: <112268.c774633652@nixpkgs.nixlore.dev>
In-Reply-To: <112268@nixpkgs.nixlore.dev>
References: <112268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112268#issuecomment-774633652
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112268` at 07981a58 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- jetbrains.idea-community <https://gist.github.com/9a182d15e97dbcf2edb35669249db9e4>
- jetbrains.idea-ultimate <https://gist.github.com/f190526a547c9f7285d960905e640575>

  2 warnings produced:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/jetbrains/common.nix:64:3:
```
   |
64 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/editors/jetbrains/common.nix:39:3:
```
   |
39 |   patchPhase = lib.optionalString (!stdenv.isDarwin) ''
   |   ^
```
