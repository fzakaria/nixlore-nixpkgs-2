From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.7.5 -> 0.7.6
Date: Tue, 09 Feb 2021 17:42:59 +0000
Message-ID: <112539.c776116256@nixpkgs.nixlore.dev>
In-Reply-To: <112539@nixpkgs.nixlore.dev>
References: <112539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112539#issuecomment-776116256
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112539` at fb66d5f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tracy <https://gist.github.com/d47c21f9c44962922d2d9684cd322990>

  3 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/tools/tracy/default.nix:38:3:
```
   |
38 |   fixupPhase = lib.optionalString stdenv.isDarwin ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/tracy/default.nix:24:3:
```
   |
24 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/tracy/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
