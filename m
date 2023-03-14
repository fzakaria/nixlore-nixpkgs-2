From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lib/testing: allow overriding `virtualisation.test.nodeNumber`
Date: Tue, 14 Mar 2023 13:50:11 +0000
Message-ID: <221173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221173
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Say you have a VM test with two nodes, but only one node is started and eventually switched to the config of the other, i.e.

    nixosTest {
      name = "foobar";
      nodes = {
        node1 = {};
        node2 = {};
      };
      testScript = { nodes, ... }: ''
        node1.start()
        node1.succeed("${nodes.node2.config.system.build.toplevel}/bin/switch-to-configuration test")
      '';
    }

then you'll end up with another IP (i.e. `192.168.1.2` instead of `192.168.1.1` on `node1` in the example above). This can be a problem when writing a test where a node's configuration must be changed while running and the IP must remain stable.

The workaround I ended up with was

    virtualisation.test.nodeNumber = lib.mkForce 1;

However this option is read-only, so currently this breaks with an evaluation error.

Since I haven't found a trivial way to override
`virtualisation.test.nodeNumber` (another module
redefining the option isn't accepted[1]), I figured it's OK to drop the immutability here.

[1] I tried to work around like this:

        let
          hackhack.options.virtualisation.test.nodeNumber = lib.mkOption {
            type = lib.types.int;
            default = 23;
          };
        in nixosTest {
          # ...
          nodes.node1.imports = [ hackhack ];
        }

    But it broke with the following error:

        error: The option `nodes.cfssl.virtualisation.test.nodeNumber' in `makeTest parameters' is already declared in `/home/ma27/Projects/mf-admin/nixpkgs/nixos/lib/testing/network.nix, via option extraBaseModules'.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221173
base-commit: 7ca65eeecf7918c4842109723809ad0e069fcc89
