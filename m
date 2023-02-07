From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Tue, 07 Feb 2023 11:50:27 +0000
Message-ID: <215110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

@NickCao got me started on the idea of using `postgresqlTestHook` for pgadmin4. The way it was before was to pass the python environment from the package `pgadmin4` to the test `pgadmin4` and run the test suite there. This was a workaround in the past, because pgadmin4 requires a working postgresql database.
This is now being done by postgresqlTestHook. This simplifies the test procedure quite a bit and also has the benefit to report errors without explicitly calling `pgadmin.tests`.

Also, since @squalus brought up the topic of starting pgadmin4 without the module (https://github.com/NixOS/nixpkgs/issues/214892),  I added a second `pgadmin4-desktopmode` package, which works without the requirement to have a nixOS module (and therefore nixOS), or access to `/var/lib/pgadmin`.

The server mode is a good multi-user environment, but for easy use cases, or just to quickly run pgadmin4 and check a database, this is quite some overkill.

Unfortunately, there is no easy way for pgadmin4 config to be changed during runtime. The config file resides within the nix store and pgadmin4 expects custom config files right next to the original config file (which is impossible in nix), or a global `/etc/pgadmin/config_system.py`. This is why I opted to add a second package.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215110
base-commit: 5f8d2c444ec45b1a37356ef65d9a618618b9213d
