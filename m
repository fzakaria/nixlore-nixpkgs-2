From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] flake: add Nixpkgs default arguments as input
Date: Mon, 14 Feb 2022 22:27:15 +0000
Message-ID: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Actually solve the problem of `nixpkgs.config` in a flake, and more.

Flakes are just functional programming with default arguments. The fact that everything has a default might throw you off, but it's still functional programming, where `follows` is apply. Enjoy!

Here's a flake producing `skype` from `legacyPackages` without the unfree error:

`flake.nix`
```nix
{
  description = "A very basic flake";

  inputs.nixpkgs.url = "github:hercules-ci/nixpkgs/add-flake-default-arguments-as-input";
  inputs.nixpkgs.inputs.parameters.follows = "parameters";
  inputs.parameters.url = "./parameters";

  outputs = { self, nixpkgs, ... }: {

    packages.x86_64-linux.skype = nixpkgs.legacyPackages.x86_64-linux.skype;

    defaultPackage.x86_64-linux = self.packages.x86_64-linux.skype;

  };
}
```
`parameters/flake.nix`
```nix
{
  outputs = { self }: {
    lib.pkgsParameters = {
      overlays = [ ];
      buildSystem = null; # same as host system
      config = {
        allowUnfree = true;
      };
    };
  };
}
```
Refs

- https://github.com/NixOS/nixpkgs/issues/158740
- https://github.com/NixOS/nixpkgs/issues/109421
- https://github.com/NixOS/nixpkgs/pull/117842
- https://github.com/NixOS/nixpkgs/issues/101101
- https://github.com/NixOS/nixpkgs/pull/101367

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160061
base-commit: 4387ecec59850280d16d0ccea61054264806d82c
