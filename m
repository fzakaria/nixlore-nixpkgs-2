From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions80: fix xls, disable xmlrpc
Date: Mon, 08 Feb 2021 03:24:03 +0000
Message-ID: <112360.c774839863@nixpkgs.nixlore.dev>
In-Reply-To: <112360@nixpkgs.nixlore.dev>
References: <112360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112360#issuecomment-774839863
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112360` at 9615817c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- php73Extensions.xmlrpc <https://gist.github.com/ef927499a400b989787fda8e4114612f>
- php73Extensions.xsl <https://gist.github.com/9a4448335d56d2f5eb29d50d425c19ff>
- phpExtensions.xmlrpc <https://gist.github.com/a99d0fcf9195e030f42a76bdeaf33c1f> (php74Extensions.xmlrpc)
- php80Extensions.xsl <https://gist.github.com/4bf753315a2f8143607e8c28e11861de>

  6 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/top-level/php-packages.nix:306:9:
```
    |
306 |         patches = lib.optionals (lib.versionOlder php.version "7.4") [
    |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/top-level/php-packages.nix:332:9:
```
    |
332 |         patches = lib.optional (lib.versionOlder php.version "7.4") (fetchpatch {
    |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/top-level/php-packages.nix:399:9:
```
    |
399 |         patches = [] ++ lib.optional (lib.versionOlder php.version "7.4") [
    |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/top-level/php-packages.nix:535:9:
```
    |
535 |         patches = lib.optionals (lib.versionOlder php.version "7.4") [
    |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/top-level/php-packages.nix:232:7:
```
    |
232 |       checkPhase = "echo n | make test";
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/php-packages.nix:234:7:
```
    |
234 |       installPhase = ''
    |       ^
```
