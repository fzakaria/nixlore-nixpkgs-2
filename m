From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Sat, 08 May 2021 06:50:03 +0000
Message-ID: <122158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change introduces the `cargoLock` argument to `buildRustPackage`,
which can be used in place of `cargo{Sha256,Hash}` or `cargoVendorDir`. It
uses the `importCargoLock` function to build the vendor
directory. Differences compared to `cargo{Sha256,Hash}`:

- Requires a `Cargo.lock` file.
- Does not require a Cargo hash.
- Retrieves all dependencies as fixed-output derivations.

This makes `buildRustPackage` much easier to use as part of a Rust
project, since it does not require updating `cargo{Sha256,Hash}` for
every change to the lock file.

To introduce this functionality, the `importCargoLock` function was
also added. This function can be used to create an output path that is
a cargo vendor directory. In contrast to e.g. `fetchCargoTarball` all
the dependent crates are fetched using fixed-output derivations. The
hashes for the fixed-output derivations are gathered from the
`Cargo.lock` file.

Usage is very simple, e.g.:
```
importCargoLock {
  lockFile = ./Cargo.lock;
}
```
would use the lockfile from the current directory.

The implementation of this function is based on Eelco Dolstra's
import-cargo:

https://github.com/edolstra/import-cargo/blob/master/flake.nix

Compared to `cargo-import`:

- We use `fetchgit` in place of `builtins.fetchGit`. This requires specifying output hashes, which can be done through the `outputHash` attribute (see the documentation). Since crates.io does not allow uploads with non-crates.io dependencies, git dependencies do not occur much in practive.
- Sync to current cargo vendoring.

cc @Ma27, @edolstra

Related issue: #89563

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122158
base-commit: 339a49503ae85b6cfd110b248010d24252d7aa45
