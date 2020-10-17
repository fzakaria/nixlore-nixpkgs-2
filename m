From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] waifu2x-converter-cpp: 5.2.4 -> 5.3.3, add OpenCL support
Date: Sat, 17 Oct 2020 18:36:05 +0000
Message-ID: <100860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100860
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, waifu2x-converter-cpp only supports GPGPU with nvidia cards (via CUDA). This PR adds support for Intel and AMD GPUs by adding ocl-icd to the library path. This PR also updates waifu2x-converter-cpp to version 5.3.3 (which requires ocl-icd at build time), because version 5.2.4 tries to place the OpenCL device binary into the nix store at runtime (and fails since it is read only).

I tested it on an i5-4300U’s integrated GPU (via beignet) and on an AMD RX480 (via rocm).

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100860
base-commit: 347cb204cae5258d28ff8789f40110ffae265780
