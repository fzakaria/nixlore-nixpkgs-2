From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: get system type from pkgs instance
Date: Tue, 26 Jul 2022 15:07:37 +0000
Message-ID: <182983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182983
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This avoids repetition when a flake `nixosSystem` caller is passing a `pkgs` instance to the function.

For example, when passing `pkgs = nixpkgs.legacyPackages.x86_64-linux` it should not be required to also pass `system = "x86_64-linux"`.

###### Examples

This change makes it possible to have similar nixosSystem and homeManagerConfiguration calls. For example:
```nix
{
  # ...
  outputs = { nixpkgs, home-manager, ... }: {

    nixosConfigurations = {
      "foo" = nixpkgs.lib.nixosSystem {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        modules = [ ./nixos/configuration.nix ];
      };
    };

    homeConfigurations = {
      "bob@foo" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        modules = [ ./home-manager/home.nix ];
      };
    };

  };
}
```
This also helps with more complex setups (passing `pkgs` is specially useful when using overlays):
```nix
{
  # ...
  outputs = { nixpkgs, home-manager, ... }:
  let
    forAllSystems = with nixpkgs.lib; genAttrs systems.flakeExposed;
  in rec {
    overlays.default = import ./overlay;

    legacyPackages = forAllSystems (system:
      import nixpkgs { inherit system; overlays = [ overlays.default ]; }
    );

    nixosConfigurations = {
      "foo" = nixpkgs.lib.nixosSystem {
        pkgs = legacyPackages.aarch64-linux;
        modules = [ ./hosts/foo ];
      };
      "bar" = nixpkgs.lib.nixosSystem {
        pkgs = legacyPackages.x86_64-linux;
        modules = [ ./hosts/bar ];
      };
    };

    homeConfigurations = {
      "bob@foo" = home-manager.lib.homeManagerConfiguration {
        pkgs = legacyPackages.aarch64-linux;
        modules = [ ./homes/bob ];
      };
      "alice@bar" = home-manager.lib.homeManagerConfiguration {
        pkgs = legacyPackages.x86_64-linux;
        modules = [ ./homes/alice ];
      };
    };
  };
}
```
`system` will still default to `builtins.currentSystem` (which, by design, does not work under flakes) when `pkgs` is not specified.
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182983
base-commit: f26b767ef0776c081b5e642bc3ddb7959772781f
