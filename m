From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pdfslicer: unvendor dependencies
Date: Wed, 17 Mar 2021 12:15:00 +0000
Message-ID: <116617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116617
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get
```
CMake Error at cmake-modules/Utils.cmake:4 (get_target_property):
  get_target_property() called with non-existent target "range-v3".
Call Stack (most recent call first):
  src/backend/CMakeLists.txt:17 (target_link_libraries_system)


CMake Error at cmake-modules/Utils.cmake:4 (get_target_property):
  get_target_property() called with non-existent target
  "fmt::fmt-header-only".
Call Stack (most recent call first):
  src/CMakeLists.txt:16 (target_link_libraries_system)


CMake Error at cmake-modules/Utils.cmake:4 (get_target_property):
  get_target_property() called with non-existent target "spdlog".
Call Stack (most recent call first):
  src/CMakeLists.txt:16 (target_link_libraries_system)
```
Does someone know how to fix that?

###### Motivation for this change
https://github.com/NixOS/nixpkgs/pull/115627#discussion_r590828838

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @strager @junrrein

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116617
base-commit: 757637581797f148c50977b6127147c5d298f9e9
