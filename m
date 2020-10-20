From: "jmpunkt" <jmpunkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luxcorerender: fix compilation
Date: Tue, 20 Oct 2020 17:22:31 +0000
Message-ID: <101195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101195
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix overwrites the include path for the OpenCL headers. However, the
overwrite does not include the required headers. The compilation fails
due to missing header files (<CL/cl.hpp>). Removing the overwrite
allows CMake to find the required headers.

###### Motivation for this change

Luxcorerender currently can not be build from master and fails on Hydra 20.09. Should be backported after being merged.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101195
base-commit: 0f3d40ef68febfc148de94225503ad7da70039fe
