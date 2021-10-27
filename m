From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] lib.evalModules: Add extendModules and type to result
Date: Wed, 27 Oct 2021 18:49:34 +0000
Message-ID: <143207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143207
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Primary goal: allow configuration systems to be embedded in other configuration systems more easily.

 - Allows the simultaneous construction of top-level invocations and
submodule types. Any configuration system that previously only exposed `evalConfig` can now also expose a type easily.

 - Allow NixOS specialisations to be expressed cleanly

Side catch:

 - Improve specialisation option docs

Example integration of modules into a configuration system (à la NixOS / home manager / arion / etc)
```nix
let
  baseConfig = lib.types.evalModules {
    modules = myBuiltInModules;
    inherit specialArgs;
  };
in {
  inherit (baseConfig) type;
  evalConfig = configuration: baseConfig.extendModules { modules = [ configuration ]; };
}
```
This is the successor of #143133.

Closes #141733

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143207
base-commit: 1a0282c0adde6a3bdfb37d11c2ae7dc22fbabafd
