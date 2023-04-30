From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Sun, 30 Apr 2023 18:50:41 +0000
Message-ID: <229159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Make `createLocally` work with both `pgsql` and `mysql`
- Automatically set `dbhost` to unix socket when using `createLocally`
- Enable `createLocally` by default (like other services do)

- Deprecate using `createLocally` with password (fixes #228971)
  - The previous implementation leaks the password content
  - For a local database, unix socket works better and is simpler

- Adds an assertion with helpful messages to assist with migrations. The gist is that current users should either:
  - Switch to socket auth, by simply unsetting `dbpassFile` (or setting it to `null`).
    - This is the most common usecase and migration should be painless.
  - If a usecase requires password auth (e.g. external database), they should explicitly disable `createLocally`
    - I think it's safe to assume that these users don't use `createLocally`. And if they do, it's an exotic setup and they can configure the database manually.

- Updated tests
  - Now all tests except `with-declarative-redis-and-secrets` use `createLocally`.
    - So we have coverage for `createLocally` with all database kinds.
  - Modified `with-declarative-redis-and-secrets` so that it covers `createLocally = false` and `dbpassFile`.
    - It's already using a file to setup redis, so I thought it makes sense to reuse it.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229159
base-commit: 895f4255d513f7e73adde15bc0ebeb5fa78580d2
