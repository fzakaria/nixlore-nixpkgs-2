From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Thu, 22 Dec 2022 02:50:53 +0000
Message-ID: <207194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Revived from #191092.

Actual TODO list:

- [x] Fix up the package
- [x] Have a proper testbed for application, goal: uploading an image and reading it.
- [x] Missing scheduler for cron tasks
- [x] basic `createLocally` options
- [x] `automaticMigration` option
- [x] Cleanup tmpfiles rules
- [x] Cleanup NGINX configuration
- [x] Cleanup NixOS module configuration: sort, freeformTypes, NGINX fragment conf
- [x] Secrets management through concatenation and `LoadCredential`
- [x] Passthrough test to package
- [x] Release notes
- [x] Create account in a test.

Future PRs & improvements (up for grabs):

- [ ] Update script.
- [ ] Horizon frontend
- [ ] Get a OAuth token, upload a picture, curl it.
- [ ] `path` unit to watch source code change and configuration to rerun the cache generation only for relevant parts.
- [ ] advanced database configuration
- [ ] advanced Redis configuration
- [ ] Livestream feature
- [ ] Configuration cache (database backed configuration) for mutable purposes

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
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207194
base-commit: d67390c8d9c992bb62ff7d6154f002f087e3c2b6
