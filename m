From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocm-runtime-ext: init at 3.5.1
Date: Wed, 15 Jul 2020 18:47:30 +0000
Message-ID: <93193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93193
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This package provides the closed-source extension for `rocm-runtime` that is necessary for OpenCL image processing.

E.g.:
```
❯ `nix-build --no-out-link -A clinfo`/bin/clinfo | grep Image
  Image support                                   No
❯ export OCL_ICD_VENDORS=`nix-build --no-out-link -A rocm-opencl-icd`/etc/OpenCL/vendors/ 
❯ export ROCR_EXT_DIR=`nix-build --no-out-link -A rocm-runtime-ext`/lib 
 `nix-build --no-out-link -A clinfo`/bin/clinfo | grep Image
  Image support                                   Yes
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93193
base-commit: aa9aa2b9dc5ceef078ea519bcb4a97b7b6c0c627
