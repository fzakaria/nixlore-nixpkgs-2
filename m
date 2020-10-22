From: "jmpunkt" <jmpunkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luxcorerender: 2.0 -> 2.4
Date: Thu, 22 Oct 2020 19:39:23 +0000
Message-ID: <101413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101413
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix the build of the package which currently fails on master and 20.09. Bumped to a new version since this version does not require OpenCL nor Cuda to be present during compile time. Both are detected dynamically during runtime. However, the executables must be compiled such that OpenCL and Cuda are potentially supported. If OpenCL or Cuda is not present during runtime, the CPU is used as a fallback.

Notice: I was not able to verify that OpenCL or Cuda works. I do not have a working configuration for OpenCL and do not own a Nvidia card. The software runs fine even if OpenCL and Cuda are not detected.

Tested the UI executable of LuxCore with
```sh
result/bin/luxcoreui $LUXCORE_SRC/scenes/psor-cube/psor-cube.cfg
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/101413
base-commit: 671fd3a3c13383cc1d7805e2b7854b5226205d07
