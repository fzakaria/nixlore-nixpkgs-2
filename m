From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cudatoolkit: set cmake flag CUDA_HOST_COMPILER to gcc
Date: Mon, 18 Jan 2021 22:20:19 +0000
Message-ID: <109838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109838
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It seems that the FindCUDA module in cmake was populating nvcc's `-ccbin` with the latest gcc, causing cmake projects using the module to try and use the newer gcc (rather than the version specified in cudatoolkit) with nvcc to build code.

It looks like this behavior was OK with gcc9 since that's what we used anyways, but with the gcc10 merge I imagine this has broken builds depending on this module (it has at least broken ethminer). This PR explicitly sets the relevant cmake option to force nvcc to use a compatible gcc.

This PR also fixes ethminer by not propagating clang flags to nvcc and bumps ethminer to v0.19.0.

Closes #109283.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109838
base-commit: 36bdd752d615e532cc31b2f8413e38e04c1dd2bb
