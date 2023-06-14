From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Wed, 14 Jun 2023 22:23:27 +0000
Message-ID: <237838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use postgres quite a bit and upgrading from old versions has proven to be too manual.

The goal here is to automate the `pg_upgrade` process to ease postgres version changes.

###### Description of changes

This adds `upgradeFrom` and `analyzeAfterUpgrade` options to `services.postgresql`.

`upgradeFrom` is used to specify an optional postgres package to upgrade from. For example:
```nix
config.services.postgresql.package = pkgs.postgresql_15;

config.services.postgresql.upgradeFrom = {
  package = pkgs.postgresql_11;
  settings.old-datadir = "/var/lib/postgresql/11.1";
  settings.link = true;
};
```
Will upgrade from 11.1 to 15 on the next `nixos-rebuild` during the pre-start script using the `link` setting.
If the old data dir is either missing or marked as upgraded, the upgrade script is noop.

The package is required since `pg_upgrade` requires paths to old binaries.

When specified, `analyzeAfterUpgrade` will run `vacuumdb --all --analyze-in-stages` as postgres suggests when `pg_upgrade` is done in the post-start script.

Comes with accompanying nixos test and documentation changes on upgrades.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [X] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237838
base-commit: 680a714e16070622be9ca8ba4dddf015c0466ebb
