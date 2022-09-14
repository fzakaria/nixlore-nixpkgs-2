From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mixRelease: refactor use rebar3WithPlugins
Date: Wed, 14 Sep 2022 14:08:29 +0000
Message-ID: <191194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191194
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Use `rebar3WithPlugins` to support dependencies that require rebar3 plugins, like the port compiler (`pc`).
Adds `buildPlugins` argument with default value of empty list for backwards compatibility.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

This is a minimal derivation that represents my motivation for this change. Mix projects can depend on Rebar3 projects which may require plugins to build. Without this change, the following derivation fails because rebar3 tries to download pc from hex.pm, which is disallowed by the sandbox.
```nix
with pkgs;
let
  packages = beam.packagesWith beam.interpreters.erlang;
  src = ./.;

  pname =  "zeromqtest";
  version = "0.1.0";
  mixEnv = "prod";

  propagatedBuildInputs = [ libsodium ];
  buildPlugins = [ packages.pc ];
  hexDeps = import ./deps.nix {
    inherit lib;
    beamPackages = packages;
    overrides = (next: prev: {
      enacl = prev.enacl.override {
        beamDeps = [ packages.pc ];
        buildInputs = [ libsodium ];
        buildPlugins = [ packages.pc ];
      };
    });
  };

  mixNixDeps = hexDeps // rec {
    inherit (packages) pc;

    chumak = packages.buildRebar3 {
      name = "chumak";
      version = "1.3.0";

      src = builtins.fetchGit {
        url = "https://github.com/zeromq/chumak.git";
        ref = "master";
        rev = "f0de0b609c668370fe6b486d733a137ee53abe9f";
      };

      beamDeps = [ hexDeps.enacl packages.pc ];
      buildInputs = [ libsodium ];
      buildPlugins = [ packages.pc ];

      CHUMAK_CURVE_LIB = "enacl";
    };
  };

in packages.mixRelease {
  inherit src pname version buildPlugins propagatedBuildInputs mixEnv mixNixDeps;
  CHUMAK_CURVE_LIB = "enacl";
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191194
base-commit: 478cbefc4e19bf886af84e031d0f53edda21af4f
