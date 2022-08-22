From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] build-support/rust: add cargoPurityFlag parameter
Date: Mon, 22 Aug 2022 09:08:55 +0000
Message-ID: <187838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Builds within a derivation must not access the network.  Cargo offers two different flags to achieve this:

* `--frozen`, which we currently use.
* `--offline`, which is less picky about the `Cargo.lock` file.

Both of these prevent access to the network.  However, adding a `[patch]` section to your `Cargo.toml` will cause `cargo build --frozen` to fail with the following error message:
```
If you want to try to generate the lock file without accessing the network, remove the --frozen flag and use --offline instead.
```
In order for nixpkgs users to be able to take advantage of Cargo `[patch]` stanzas, we need to provide a way for them to request `--offline` be used instead of `--frozen`.  This commit adds a `cargoPurityFlag` parameter which does that.

Simply changing `--frozen` to `--offline` across the board seemed too risky to me.  The Cargo manual has the following warning:

> Beware that this may result in different dependency resolution than online mode. Cargo will restrict itself to crates that are downloaded locally, even if there might be a newer version as indicated in the local copy of the index.

https://doc.rust-lang.org/cargo/commands/cargo-build.html?highlight=frozen#manifest-options

https://doc.rust-lang.org/cargo/reference/overriding-dependencies.html#the-patch-section

###### Things done

- Built on platform(s)
  - [X] powerpc64le-linux
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187838
base-commit: f8fc2323e9ba9d25aebef0a15cec5ca5cabdc495
