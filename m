From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.packaging: Fix cross compilation
Date: Fri, 12 Mar 2021 14:17:58 +0000
Message-ID: <116059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
nix-build -A pkgsCross.aarch64-multiplatform.python3Packages.packaging
```
```
error: build of '/nix/store/0xbsw9pqm6sblz1nq92gmw0nxz3dcs1d-python3.8-packaging-20.8-aarch64-unknown-linux-gnu.drv' on 'ssh://martha.r' failed: error: --- Error --- nix-daemon                                                                                                                                                                            builder for '/nix/store/0xbsw9pqm6sblz1nq92gmw0nxz3dcs1d-python3.8-packaging-20.8-aarch64-unknown-linux-gnu.drv' failed with exit code 2; last 10 log lines:                      File "<frozen importlib._bootstrap>", line 1014, in _gcd_import                                                                                                               File "<frozen importlib._bootstrap>", line 991, in _find_and_load                                                                                                             File "<frozen importlib._bootstrap>", line 961, in _find_and_load_unlocked                                                                                                    File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed                                                                                                  File "<frozen importlib._bootstrap>", line 1014, in _gcd_import                                                                                                               File "<frozen importlib._bootstrap>", line 991, in _find_and_load                                                                                                             File "<frozen importlib._bootstrap>", line 973, in _find_and_load_unlocked                                                                                                  ModuleNotFoundError: No module named 'setuptools'                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       builder for '/nix/store/0xbsw9pqm6sblz1nq92gmw0nxz3dcs1d-python3.8-packaging-20.8-aarch64-unknown-linux-gnu.drv' failed with exit code 1
```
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116059
base-commit: 165e0ccebdbb5d14f369aa016b4dd7be15ab0f8d
