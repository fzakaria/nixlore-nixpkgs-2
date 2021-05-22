From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74.extensions.iconv: fix error signalling
Date: Sat, 22 May 2021 23:08:54 +0000
Message-ID: <124075.c846474354@nixpkgs.nixlore.dev>
In-Reply-To: <124075@nixpkgs.nixlore.dev>
References: <124075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124075#issuecomment-846474354
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124075` at 024243ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- hhvm
- libsForQt512.kcachegrind
- php73Packages.phpmd

  47 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
- drush
- icingaweb2
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php73
- php73Extensions.iconv
- php73Packages.box
- php73Packages.composer
- php73Packages.composer1
- php73Packages.deployer
- php73Packages.php-cs-fixer
- php73Packages.php-parallel-lint
- php73Packages.phpcbf
- php73Packages.phpcs
- php73Packages.phpstan
- php73Packages.psalm
- php73Packages.psysh
- php74Extensions.iconv
- php74Packages.box
- php74Packages.composer
- php74Packages.composer1
- php74Packages.deployer
- php74Packages.php-cs-fixer
- php74Packages.php-parallel-lint
- php74Packages.phpcbf
- php74Packages.phpcs
- php74Packages.phpmd
- php74Packages.phpstan
- php74Packages.psalm
- php74Packages.psysh
- pulseeffects-legacy
- pulseeffects-pw
- qcachegrind
- rss-bridge-cli
- unit
- wp-cli
- yle-dl

  6 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/php-packages.nix:240:7:
```
    |
240 |       installPhase = ''
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:416:11:
```
    |
416 |           (pkgs.writeText "zend_file_cache_config.patch" ''
    |           ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:345:11:
```
    |
345 |           (fetchpatch {
    |           ^
```
- warning: unused-argument

Unused argument: `fetchgit`.
Near pkgs/top-level/php-packages.nix:1:22:
```
  |
1 | { stdenv, lib, pkgs, fetchgit, phpPackage, autoconf, pkg-config, re2c
  |                      ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/top-level/php-packages.nix:238:7:
```
    |
238 |       checkPhase = "echo n | make test";
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:313:11:
```
    |
313 |           (fetchpatch {
    |           ^
```
--------

Result of `nixpkgs-review pr 124075` at 024243ba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- libsForQt512.kcachegrind
- pulseeffects-legacy
- pulseeffects-pw

  1 package failed to build:

- unit <https://gist.github.com/e494be99d554adaae5a8a12d973afdcc>

  18 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
- drush
- icingaweb2
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php73
- qcachegrind
- wp-cli
- yle-dl

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
