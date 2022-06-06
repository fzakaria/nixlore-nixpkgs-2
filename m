From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 06 Jun 2022 14:16:51 +0000
Message-ID: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Use the module system to replace the NixOS test framework's custom glue.

 - NixOS tests can now use `imports` and other module system features.
 - Type checking for the test arguments.
 - Tests can now define overrides for interactive use.
 - Network-wide test setup can now be reusable; example:
     - A setup with all VMs configured to use a DNS server
     - Split long, slow tests into multiple tests that import a
       common module that has most of the setup.
 - We now have a module for test matrices / parameterized tests. We can stop reinventing the wheel, which we've done in many ways.
   - Generic support for version matrix + package passthru pattern (TBD)
 - (TBD) "generated" options reference docs
 - Implementation cleanup: aspects that had to be wired through all the glue are now in their own files.
    - `testing/interactive.nix`: just a couple of lines that can be ignored by the other modules, as opposed to wiring it through what is now `testing/run.nix`.
    - `testing/network.nix`, etc
 - For supporting containerized tests, the flexibility of the module system will be useful.

All in all, this quite significantly collapses the number of layers and custom expressions that test authors have to deal with.

Also, more info in the expanded commit messages.

TODO:

 - [ ] clean up commit history
 - [ ] self-review the docs; make sure suggestions were applied correctly while rebasing
 - [x] AVOIDED: https://github.com/NixOS/nixpkgs/pull/177576
 - [x] https://github.com/NixOS/nixpkgs/pull/177157
 - [x] #163617
    - `defaults` option
 - [x] do something about the now-legacy code that's duplicated
    - ~either move to "legacy" directory and leave in place until all migrated?~
    - ~or big bang and monitor the fallout~
    - use `nixos-test-staging` jobset in hydra
      - before rebase
         - latest _complete_ comparison https://hydra.nixos.org/eval/1768916?compare=1768212&full=0
      - baseline eval 2 https://hydra.nixos.org/eval/1769103
         - first comparison of 2nd rebase https://hydra.nixos.org/eval/1769104?compare=1769103&full=0
 - [x] maybe not put `name` in `specialArgs`; feasible with some `network.nix` refactoring to make the node `config` skeleton static.
 - [x] convert a couple more tests
        done:
          - `_3proxy`
          - `acme`
          - `adguardhome`
          - `aesmd`
          - `agate`
          - `avahi`
          - `cassandra`
          - `oci-containers`
          - `hostname`
          - `networking`
 - [x] docs in the manual
 - [x] do a real example of multi-dimensional matrix; have tested this manually but example was not commit-worthy
     - [x] test with variant that has extra configuration: `avahi`
     - [x] test with parameter: `oci-containers`
     - [x] demonstrate 2+ orthogonal choices (`networking`: `implementation` and `testcase` axes)
     - [ ] (unnecessary) demonstrate how to prune irrelevant choices (`matrix.<choice>.enable = false` + `matrix.<choice>.after`)
        - [x] with enable (`cassandra.passthru.tests.nixos`)
        - [ ] (unnecessary) with nesting (if that works)
 - [x] add an example that modifies the nixos config directly from `matrix` (as `value.<value>` is a "parallel universe" of the entire test config) -> `avahi`
 - [x] `matrix`: rename `value` to `module`?
 - [x] #179351
 - [x] generated docs

Closes #144110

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176557
base-commit: 0c8b7344875051da7f84b0c608534f9911641a90
