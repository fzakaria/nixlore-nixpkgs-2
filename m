From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpExtensions.opcache: fix test environment for darwin
Date: Mon, 06 Feb 2023 21:47:52 +0000
Message-ID: <215004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215004
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The opcache extension has some tests starting a local server which is blocked by default on darwin systems.
The `__darwinAllowLocalNetworking` is set for the opcache extension but [it gets dropped](https://github.com/NixOS/nixpkgs/blob/2b013e9bc2a74fc63ff6714485b4a4325be59c00/pkgs/stdenv/generic/make-derivation.nix#L281).

I'm not sure if this is the right way to handle that but it looks like it is good enough to fix the test failures we were seeing. If someone knows if there is a better way to handle this and have the ability to test it, please advise.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review pr 215004` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.php.withExtensions-enables-previously-disabled-extensions

  76 packages built:

- adminer
- php (apacheHttpdPackages.php ,php81)
- arcanist
- bookstack
- drush
- easyeffects
- freshrss
- icingaweb2
- libsForQt5.kcachegrind (plasma5Packages.kcachegrind)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/215004
base-commit: a9b92e4c396b4ff073bd5d730c30905c3c6359c8
