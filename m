From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Sun, 14 Mar 2021 23:45:06 +0000
Message-ID: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This upgrades SageMath to a newer version.

Tips: You can test only particular tests to save resources by the following expression:
```
# files: a list of files in the source code you want to test
nix-build -E 'with (import ./. {}); sage.tests.override { files = [
  "src/sage/geometry/polyhedron/base.py"
  "src/sage/matrix/matrix_double_dense.pyx"
]; }'
```
Candidates for new packages:
- [ ] [4ti2](https://4ti2.github.io/)
- [ ] [Bertini](https://bertini.nd.edu/)
- [ ] [Normaliz](https://www.normaliz.uni-osnabrueck.de/)
- [ ] [TOPCOM](http://www.rambau.wm.uni-bayreuth.de/TOPCOM/)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116365
base-commit: fce51c84574b3a17f0cc53792189aeff4abc5663
