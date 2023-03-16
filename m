From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: Add support for build kinds
Date: Thu, 16 Mar 2023 07:41:04 +0000
Message-ID: <221440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221440
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds proper support for build kinds. Based on cargo.

A new top-level parameter `buildKinds` can specify which build kinds should
be compiled. By default for backwards compatibility the build kinds are
["lib" "bin"], with "test" added if `buildTests` is true.

Currently available build kinds: ["lib" "bin" "test" "example" "bench"].
When a build kind is disabled, all builds of that kind will be skipped.

Additionally, all values in `crateBin` can now take new parameters. This
is to set the kind of binary should be built, and whether it should be
benched or tested. For backwards compatibility if not set, it is of kind
"bin" along with `test` set to true when `buildTests` are true.
```nix
{
  name = "xxx"; # existing
  src_path = "xxx"; # existing
  kind = "bin"; # Same values as `buildKinds` with exclusion of lib
  harness = true;
  test = true;
  bench = true;
  harness = true;
}
```
Setting harness determines whether to use the libtest harness, as in
cargo. For the library, use the top-level `libHarness` parameter.
It only matters when compiling for bench or test kinds.

As before, it is up to the user to create multiple `buildRustCrate`
derivations providing the proper dependencies for different kinds.

Autodiscovery is performed, as in cargo 2015, when no binaries of the
specified kind are set in `crateBin`.

There are no breaking changes to the buildRustCrate api. But this
deprecates the use of `buildTests` in favor of `buildKind = ["test"]`

###### Description of changes

This is marked as a draft until I write a PR for `crate2nix` in case the api ergonomics can be improved.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux - `pkgs.tests.buildRustCrate`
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
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221440
base-commit: 8276a165b9fa3db1a7a4f29ee29b680e0799b9dc
