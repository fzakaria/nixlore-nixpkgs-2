From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pagmo2: add platforms and unbreak on darwin
Date: Wed, 24 Aug 2022 22:14:44 +0000
Message-ID: <188231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188231
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- added `platform` variable to pagmo2 (previous value: none)
- fix compile flags to allow compilation on darwin (previously: would error out on compile with message `clang-11: error: invalid linker name in argument '-fuse-ld=gold'`)
- disable ipopt on darwin. For reasons I can't figure out, enabling it will cause it to fail tests:
```83/85 Test #84: ipopt ............................***Failed    0.60 sec
Running 9 test cases...

 objevals:        objval:      violated:    viol. norm:
         1         35.564              1           19.7 i

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)
/tmp/nix-build-pagmo2-2.18.0.drv-0/source/tests/ipopt.cpp:94: error: in "ipopt_evolve_test_01": check Ipopt::Solve_Succeeded == algo.extract<ipopt>()->get_last_opt_result() has failed [0 != -12]
/tmp/nix-build-pagmo2-2.18.0.drv-0/source/tests/ipopt.cpp:96: error: in "ipopt_evolve_test_01": check !algo.extract<ipopt>()->get_log().empty() has failed
/tmp/nix-build-pagmo2-2.18.0.drv-0/source/tests/ipopt.cpp:166: error: in "ipopt_failure_modes": exception std::invalid_argument expected but not raised
/tmp/nix-build-pagmo2-2.18.0.drv-0/source/tests/ipopt.cpp:172: error: in "ipopt_failure_modes": exception std::invalid_argument expected but not raised
/tmp/nix-build-pagmo2-2.18.0.drv-0/source/tests/ipopt.cpp:178: error: in "ipopt_failure_modes": exception std::invalid_argument expected but not raised
/tmp/nix-build-pagmo2-2.18.0.drv-0/source/tests/ipopt.cpp:186: error: in "ipopt_failure_modes": exception std::invalid_argument expected but not raised
Tried to set Option: hello,. It is not a valid option. Please check the list of available options.
Tried to set Option: hello, world. It is not a valid option. Please check the list of available options.
Tried to set Option: hello, world. It is not a valid option. Please check the list of available options.

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

Optimisation return status: Invalid_Option (value = -12)

*** 6 failures are detected in the test module "ipopt_test"
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188231
base-commit: faef00229e62d7f82dbe57674d0ffa6ee82e9b43
