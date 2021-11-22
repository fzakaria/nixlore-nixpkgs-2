From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libredirect: implement port-remapping
Date: Mon, 22 Nov 2021 22:00:05 +0000
Message-ID: <147054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147054
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is my proposed approach to address the perennial darwin problem of network port collisions during the check phases of multiple packages built in parallel.

For anyone who hasn't experienced this problem - because darwin lacks network namespaces, tests which exercise network functionality share the same loopback interface, and two build processes attempting to claim the same port at the same time will interfere with each other, leading to unexplained test failures. You'd think this happens extremely rarely, but in fact it happens frequently with python packages as most changes will trigger a rebuild of both the `python38Packages` version and `python39Packages` version at the same time. This causes spurious failures both for reviewers running `nixpkgs-review` and also on hydra when both packages happen to get scheduled onto the same node at the same time.

An example hydra package that's failing right now due to this is `python3Packages.zeroconf` on darwin: https://hydra.nixos.org/build/158208739

This change gives `libredirect` the ability to intercept calls to the socket api and transparently remap the port to another. The remapping is controlled by the environment variable `NIX_PORT_REMAP_SEED`, the idea being that processes sharing the same "seed" value will be able to communicate with one another seamlessly while processes with a different seed value will be able to communicate over the same apparent port to _their_ cooperating processes without anything interfering with each other.

It's intended that builds will set the `NIX_PORT_REMAP_SEED` to e.g. `$RANDOM` in the `preCheck`, thus assigning a unique value for each build. I know that might make some people uncomfortable introducing a possible source of nondeterminism here, but please consider the nondeterminism of the _existing_ situation on darwin.

For the actual permutation of the ports, I was going to do some fancy pseudorandom nonsense, but for now I decided to keep it simple and effectively use the "seed" as an offset.

Ports below `RESERVED_PORT_MAX` are excluded from the scheme - they shouldn't be used by test suites anyway and we don't want to risk remapping an unreserved port to a reserved port and throw failures that way.

~This still needs tests, which I've started but I think I'm going to defer until 21.11 is out as ZHF (#144627) is more pressing right now.~ Done

(why configure using a "seed" and not a literal offset value? after all `$RANDOM` gives you a 15bit integer... well, parsing integers can fail and `libredirect` doesn't have a nice way of handling failures. running a simple FNV hash can't really fail. also it's better not to make any promises to the user over how we're going to do the remapping)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147054
base-commit: 509e54103a3e6505e2ebe94622d3ff191d70749d
