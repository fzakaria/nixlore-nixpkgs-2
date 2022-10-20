From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Build `pulumi` binary and packages from source
Date: Thu, 20 Oct 2022 15:43:03 +0000
Message-ID: <196945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196945
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

We currently have `pulumi-bin` in `nixpkgs` which packages the binary release of `pulumi` and various packages (aka plugins). This PR builds `pulumi` and the following packages from source:

- `pulumi-aws-native`
- `pulumi-azure-native`
- `pulumi-language-python`
- `pulumi-random`

The Python package `python310Packages.pulumi` now relies on the same version and source as the `pulumi` packages built from source. This also resolves a bug previously mentioned in #196039.

We did not delete the `pulumi-bin` package. It is still available using the same name. We just renamed the directory holding the derivation from `pulumi/` to `pulumi-bin/`. The `pulumi/` directory is now home of the derivation added in this PR.

The `pulumi-bin` derivation still bundles many more packages than those mentioned above. Therefore, it makes sense to keep it until we build them from source too (PRs welcome 🙂).

If you want to use `pulumi` built from source together with a binary-only package only available in `pulumi-bin`, you can do the following:
```nix
pkgs.pulumi.withPackages (ps: [ ps.pulumi-azure-native pkgs.pulumi-bin ])
```
This appends `${pkgs.pulumi-bin}/bin` to `PATH`.

Notifying maintainers of `pulumi-bin`: @ghuntley @peterromfeldhk @jlesquembre @cpcloud

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/196945
base-commit: f804318543bece66b7d0cd55163c19ac8a83dcb0
