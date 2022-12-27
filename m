From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: use nativeBuildInputs with runCommand instead of inlining
Date: Tue, 27 Dec 2022 03:57:02 +0000
Message-ID: <207915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207915
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This makes cross-compilation not only easier, but possible, as most of these derivations didn't reference the packages correctly to allow the binaries to run on the build systwm.

This is based off 26f704b545838084e334f37d434a648c0c564ffd (#206775).

After this was merged, we noticed the install tests weren't pulling in all the necessary dependencies for a system build. This has happened in the past, but nothing obvious stands out when examining this change.

To summarize: this is because `nativeBuildInputs` always picks the `dev` output of a given derivation. This never ocurred for the other packages, as they either had a `bin` output that was specified, or had no dev output at all.

The exception to this is Nix, which has an `out` output with its binaries, and a `dev` output. So, when using `nativeBuildInputs`, `nix.dev` was referenced instead of `nix.out`, which the test VM's store doesn't contain.

In addition to this fix, I've cleaned up the original commit a bit. Specifically, I:

1. Removed usages of `with pkgs` if it wasn't already in use in the derivation.
2. Removed unrelated formatting changes.
3. Removed an unrelated move from `runCommand` to `runCommandLocal` in `nixos/modules/installer/tools/nixos-build-vms/build-vms.nix`.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux, `tests.installer.simpleUefiSystemdBoot` + `tests.step-ca`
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
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207915
base-commit: 77e33fa1bf83a2a3ae2631b7619f0307cc5971e4
