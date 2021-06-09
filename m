From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] php.extensions: Updates to multiple extensions
Date: Wed, 09 Jun 2021 12:45:19 +0000
Message-ID: <126351.c857663183@nixpkgs.nixlore.dev>
In-Reply-To: <126351@nixpkgs.nixlore.dev>
References: <126351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126351#issuecomment-857663183
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126351` at 147c66e0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages built successfully:

- libcouchbase
- php74Extensions.couchbase
- php74Extensions.igbinary
- php74Extensions.mongodb
- php74Extensions.pcov
- php74Extensions.protobuf
- php74Extensions.redis
- php74Extensions.xdebug
- php80Extensions.couchbase
- php80Extensions.igbinary
- php80Extensions.mongodb
- php80Extensions.pcov
- php80Extensions.protobuf
- php80Extensions.redis
- php80Extensions.xdebug

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/build-support/build-pecl.nix:36:3:
```
   |
36 |   checkPhase = "NO_INTERACTON=yes make test";
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/php-packages/protobuf/default.nix:1:26:
```
  |
1 | { buildPecl, lib, pcre2, fetchpatch }:
  |                          ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libcouchbase/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/php-packages/couchbase/default.nix:22:5:
```
   |
22 |     (writeText "php-couchbase.patch" ''
   |     ^
```
