From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] soapysdr: fix CMAKE_INSTALL_LIBDIR for runtime module loading
Date: Wed, 07 Jul 2021 20:34:15 +0000
Message-ID: <129576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129576
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this sets the `CMAKE_INSTALL_LIBDIR` to `lib` (relative-path)
instead of the default absolute path. this is due to soapysdr
concatenating it with the value of `CMAKE_INSTALL_PREFIX` for
module discovery and which also is an absolute-path, leading
to an invalid "double-absolute" path.

###### Motivation for this change

I recently encountered problems in using gqrx with my SDRplay RSP1A, wherein SoapySDR didn't find the libsdrPlaySupport module and failed with `SoapySDR::Device::make() no match`.
After inspection with `strace` i found, that SoapySDR looks for modules in `/nix/store/p66f9qf80jlp9bcwvsri93vnbcwiim0i-soapysdr-0.8.0//nix/store/p66f9qf80jlp9bcwvsri93vnbcwiim0i-soapysdr-0.8.0/lib/SoapySDR/modules0.8`
The path seems definitively wrong as the prefix to the package directory is duplicated.
Looking into the [SoapySDR source](https://github.com/pothosware/SoapySDR/blob/master/lib/Modules.in.cpp#L126) shows, that - in the end - the library at runtime concatenates the values of `CMAKE_INSTALL_PREFIX` and `CMAKE_INSTALL_LIBDIR`, which both are absoulte paths in NixOS by default, if I understand that correctly, thus leading to the above invalid path.

Looking around in nixpkgs, I found multiple examples of setting `CMAKE_INSTALL_PREFIX` to `lib`, to avoid this problem. So I guess, this might be the correct solution to this problem.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129576
base-commit: 5e8bfbb4c7fd0534d9aa4b1b54da278f96ee3512
