From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] php74.extensions.iconv: fix error signalling
Date: Sun, 23 May 2021 12:24:42 +0000
Message-ID: <124136.c846554927@nixpkgs.nixlore.dev>
In-Reply-To: <124136@nixpkgs.nixlore.dev>
References: <124136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124136#issuecomment-846554927
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124136` at ffb99acc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- hhvm
- php73Packages.phpmd

  41 packages built successfully:

- adminer
- arcanist
- drush
- icingaweb2
- libsForQt5.kcachegrind (kdeApplications.kcachegrind ,libsForQt515.kcachegrind)
- libsForQt512.kcachegrind
- libsForQt514.kcachegrind
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php (php74)
- php73
- php73Extensions.iconv
- php73Packages.box
- php73Packages.composer
- php73Packages.composer2
- php73Packages.php-cs-fixer
- php73Packages.php-parallel-lint
- php73Packages.phpcbf
- php73Packages.phpcs
- php73Packages.phpstan
- php73Packages.psalm
- phpExtensions.iconv (php74Extensions.iconv)
- phpPackages.box (php74Packages.box)
- phpPackages.composer (php74Packages.composer)
- phpPackages.composer2 (php74Packages.composer2)
- phpPackages.php-cs-fixer (php74Packages.php-cs-fixer)
- phpPackages.php-parallel-lint (php74Packages.php-parallel-lint)
- phpPackages.phpcbf (php74Packages.phpcbf)
- phpPackages.phpcs (php74Packages.phpcs)
- phpPackages.phpmd (php74Packages.phpmd)
- phpPackages.phpstan (php74Packages.phpstan)
- phpPackages.psalm (php74Packages.psalm)
- pulseeffects
- qcachegrind
- unit
- wp-cli
- yle-dl

  7 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:427:9:
```
    |
427 |         (pkgs.writeText "php-couchbase.patch" ''
    |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/php-packages.nix:279:7:
```
    |
279 |       installPhase = ''
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/top-level/php-packages.nix:923:7:
```
    |
923 |       checkPhase = "echo n | make test";
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/php-packages.nix:925:7:
```
    |
925 |       installPhase = ''
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/php-packages.nix:313:7:
```
    |
313 |       installPhase = ''
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:998:11:
```
    |
998 |           (fetchpatch {
    |           ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/php-packages.nix:197:7:
```
    |
197 |       installPhase = ''
    |       ^
```
--------

Result of `nixpkgs-review pr 124136` at ffb99acc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- pulseeffects

  1 package failed to build:

- yle-dl <https://gist.github.com/aee9000d87529c0763311634263bbeea>

  18 packages built successfully:

- adminer
- arcanist
- drush
- icingaweb2
- libsForQt5.kcachegrind (kdeApplications.kcachegrind ,libsForQt515.kcachegrind)
- libsForQt512.kcachegrind
- libsForQt514.kcachegrind
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php (php74)
- php73
- qcachegrind
- unit
- wp-cli

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
