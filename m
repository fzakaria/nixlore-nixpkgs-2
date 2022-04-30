From: "davidscherer" <davidscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix rust nondeterminism
Date: Sat, 30 Apr 2022 02:41:15 +0000
Message-ID: <170981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170981
X-GitHub-Login: davidscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fix the nondeterminism of buildRustCrate reported in #130309

Essentially reverts #57936 which introduced the nondeterminism while also making codegen-units configurable as in #132721

The codegen-units option of rustc affects the output of the build (as is documented), so it's not safe to default it to NIX_BUILD_CORES which may differ between builds of the same derivation (especially on different machines).  Default it to 1 since that supposedly produces the most efficient binaries but also make it configurable.  As far as I know, any fixed value should be deterministic.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux

- [x] Tested, as applicable:

Before (d731df50f2ead61a08b8da3403f8eb3d115b85c2):
```shell-session
$ nix-build -A cargo-download --no-out-link --cores 1 --no-substitute
/nix/store/cknil3jb6h81f52rklmxsnpcyll786a2-rust_cargo-download-0.1.2
$ nix-build -A cargo-download --no-out-link --cores 1 --no-substitute --check
/nix/store/cknil3jb6h81f52rklmxsnpcyll786a2-rust_cargo-download-0.1.2
$ nix-build -A cargo-download --no-out-link --cores 3 --no-substitute --check
error: derivation '/nix/store/yb0gfvzip97d6h5cdva2bjjixnxpgs12-rust_cargo-download-0.1.2.drv' may not be deterministic: output '/nix/store/cknil3jb6h81f52rklmxsnpcyll786a2-rust_cargo-download-0.1.2' differs
````

After:
```shell-session
$ nix-build -A cargo-download --no-out-link --cores 1
/nix/store/ny86k3pp79y4biwzlaybh63rp207si20-rust_cargo-download-0.1.2
$ nix-build -A cargo-download --no-out-link --cores 1 --check
/nix/store/ny86k3pp79y4biwzlaybh63rp207si20-rust_cargo-download-0.1.2
$ nix-build -A cargo-download --no-out-link --cores 3 --check
/nix/store/ny86k3pp79y4biwzlaybh63rp207si20-rust_cargo-download-0.1.2
```
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170981
base-commit: b9387eced5da20a03c0f4f32ba4c4552620a0c69
