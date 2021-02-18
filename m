From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clojure-lsp: migrate to GraalVM
Date: Thu, 18 Feb 2021 09:06:52 +0000
Message-ID: <111864.c781195682@nixpkgs.nixlore.dev>
In-Reply-To: <111864@nixpkgs.nixlore.dev>
References: <111864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111864#issuecomment-781195682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111864` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- clojure-lsp: plain log <https://termbin.com/cxua>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

clojure-lsp:

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/misc/clojure-lsp/default.nix:33:3:
```
   |
33 |   buildPhase = with lib; ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/tools/misc/clojure-lsp/default.nix:44:3:
```
   |
44 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/clojure-lsp/default.nix:38:3:
```
   |
38 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Unused argument: `fetchurl`.
Near pkgs/development/tools/misc/clojure-lsp/default.nix:1:29:
```
  |
1 | { lib, stdenv, callPackage, fetchurl, fetchFromGitHub, leiningen, openjdk11
  |                             ^
```
