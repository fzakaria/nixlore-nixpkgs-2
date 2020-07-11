From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] rocm-opencl-icd: init at 3.5.0
Date: Sat, 11 Jul 2020 08:40:04 +0000
Message-ID: <92914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92914
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds the open source AMD ROCm packages for OpenCL support. All the heavy lifting was done by @acowley in the [nixos-rocm](https://github.com/nixos-rocm/nixos-rocm) project. All credit for this work should go to Anthony. I only cleaned up the derivations a little to conform more to nixpkgs guidelines.

I did some very preliminary testing by trying Blender's OpenCL support. Blender seems to pick it up fine.

@acowley I had some questions:

* Should I add you as maintainer of these packages?
* Is `patchelf` in rocm-opencl-runtime still necessary? `clinfo` seems to work fine without? I guess we could also consider removing the `clinfo` binary, since it is already provided by the `clinfo` package in `nixpkgs`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/92914
base-commit: ceac51fdc4aa9259e9f65b0aa3dfaa6754f3127b
