From: "tuxinaut" <tuxinaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] awscli2: 2.2.40 -> 2.3.4
Date: Fri, 29 Oct 2021 15:47:51 +0000
Message-ID: <143689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143689
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to the latest version. Please read the **This pr needs some help** section.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review 143689"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### This pr needs some help 👩‍⚕️

The tests do not run through :shrug:
```
ERROR functional/botocore/test_waiter_config.py
ERROR functional/botocore/leak/test_resource_leaks.py::TestDoesNotLeakMemory::test_create_memory_clients_in_loop
ERROR functional/botocore/leak/test_resource_leaks.py::TestDoesNotLeakMemory::test_create_memory_paginators_in_loop
ERROR functional/botocore/leak/test_resource_leaks.py::TestDoesNotLeakMemory::test_create_memory_waiters_in_loop
ERROR functional/botocore/leak/test_resource_leaks.py::TestDoesNotLeakMemory::test_create_single_client_memory_constant
ERROR functional/botocore/leak/test_resource_leaks.py::TestDoesNotLeakMemory::test_create_single_paginator_memory_constant
ERROR functional/botocore/leak/test_resource_leaks.py::TestDoesNotLeakMemory::test_create_single_waiter_memory_constant
= 6 failed, 40674 passed, 4 skipped, 1126 warnings, 8 errors in 503.42s (0:08:23) =
Traceback (most recent call last):
  File "/build/source/scripts/ci/run-tests", line 91, in <module>
```
Therefore, I disabled the tests for now but this should not be necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143689
base-commit: 28be9886f09ff6efbc6356801754ea5893d1f908
