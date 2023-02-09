From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpExtensions.opcache: remove flaky test on darwin
Date: Thu, 09 Feb 2023 17:03:17 +0000
Message-ID: <215539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215539
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Some of the tests of ext-opcache are flaky on darwin.
Issue is not obvious to me and I cannot troubleshoot this locally.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review pr 215539` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  76 packages built:

- adminer
- php (apacheHttpdPackages.php)
- arcanist
- bookstack
- drush
- easyeffects
- freshrss
- icingaweb2
- libsForQt5.kcachegrind
- lsp-plugins
- matomo
- matomo-beta
- n98-magerun
- n98-magerun2
- nagios
- nextcloud-news-updater
- nominatim
- pdepend
- phoronix-test-suite
- php80
- php80Extensions.opcache
- php80Packages.box
- php80Packages.composer
- php80Packages.deployer
- php80Packages.grumphp
- php80Packages.phan
- php80Packages.phing
- php80Packages.phive
- php80Packages.php-cs-fixer
- php80Packages.php-parallel-lint
- php80Packages.phpcbf
- php80Packages.phpcs
- php80Packages.phpmd
- php80Packages.phpstan
- php80Packages.psalm
- php80Packages.psysh
- php81Extensions.opcache
- php81Packages.box
- php81Packages.composer
- php81Packages.deployer
- php81Packages.grumphp
- php81Packages.phan
- php81Packages.phing
- php81Packages.phive
- php81Packages.php-cs-fixer
- php81Packages.php-parallel-lint
- php81Packages.phpcbf
- php81Packages.phpcs
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psalm
- php81Packages.psysh
- php82
- php82Extensions.opcache
- php82Packages.box
- php82Packages.composer
- php82Packages.deployer
- php82Packages.grumphp
- php82Packages.phan
- php82Packages.phing
- php82Packages.phive
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpcbf
- php82Packages.phpcs
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
- platformsh
- pulseeffects-legacy
- qcachegrind
- snipe-it
- unit
- wp-cli
- yle-dl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215539
base-commit: d53177da93afb7492b8681b6933a2dd5d547d7ad
