From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport 21.05] php.extensions: Updates to multiple extensions
Date: Sun, 13 Jun 2021 13:21:41 +0000
Message-ID: <126743.c860210328@nixpkgs.nixlore.dev>
In-Reply-To: <126743@nixpkgs.nixlore.dev>
References: <126743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126743#issuecomment-860210328
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126743` at 78212010 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- php80Extensions.couchbase <https://gist.github.com/4c78be27b42c488e1404c8351f64a048>

  32 packages built successfully:

- php73Extensions.ast
- php73Extensions.couchbase
- php73Extensions.event
- php73Extensions.igbinary
- php73Extensions.maxminddb
- php73Extensions.mongodb
- php73Extensions.pcov
- php73Extensions.protobuf
- php73Extensions.redis
- php73Extensions.swoole
- php73Extensions.xdebug
- php74Extensions.ast
- php74Extensions.couchbase
- php74Extensions.event
- php74Extensions.igbinary
- php74Extensions.maxminddb
- php74Extensions.mongodb
- php74Extensions.pcov
- php74Extensions.protobuf
- php74Extensions.redis
- php74Extensions.swoole
- php74Extensions.xdebug
- php80Extensions.ast
- php80Extensions.event
- php80Extensions.igbinary
- php80Extensions.maxminddb
- php80Extensions.mongodb
- php80Extensions.pcov
- php80Extensions.protobuf
- php80Extensions.redis
- php80Extensions.swoole
- php80Extensions.xdebug

  7 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/build-support/build-pecl.nix:36:3:
```
   |
36 |   checkPhase = "NO_INTERACTON=yes make test";
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/php-packages/mongodb/default.nix:20:3:
```
   |
20 |   meta.maintainers = lib.teams.php.members;
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/php-packages/xdebug/default.nix:14:3:
```
   |
14 |   meta.maintainers = lib.teams.php.members;
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/php-packages/redis/default.nix:17:3:
```
   |
17 |   meta.maintainers = lib.teams.php.members;
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/php-packages/pcov/default.nix:11:3:
```
   |
11 |   meta.maintainers = lib.teams.php.members;
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/php-packages/ast/default.nix:9:3:
```
  |
9 |   meta.maintainers = lib.teams.php.members;
  |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/php-packages/igbinary/default.nix:13:3:
```
   |
13 |   meta.maintainers = lib.teams.php.members;
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
