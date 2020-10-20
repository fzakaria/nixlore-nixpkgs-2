From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] sage: 8.9 -> 9.1
Date: Tue, 20 Oct 2020 03:35:21 +0000
Message-ID: <101116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101116
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**THIS DOES NOT WORK YET**

This change updates `sage` to a newer version. Migrating to Python 3 is out of scope for this moment.

Currently, it fails to build `sagelib` with the following error:
```
g++ -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/build/cythonized/sage/libs/linbox/linbox_flint_interface.o -L/nix/store/a9w45db5c2gyjv3zhdvarm7rw8s6a3jl-linbox-1.6.3/lib -L/nix/store/f48376wgp8cy00sxglmk79dv0ga5xvid-givaro-4.1.1/lib -L/build/sage-src-9.1/lib -L/nix/store/a3zwdl2m606mynzxcqa77ymk6a3j9nnf-python-2.7.18/lib -llinbox -lgivaro -lflint -lgmp -lgmpxx -lcblas -lstdc++ -lpython2.7 -o build/lib.linux-x86_64-2.7/sage/libs/linbox/linbox_flint_interface.so @LINBOXSAGE_LIBS@ -fopenmp
g++: error: LINBOXSAGE_LIBS@: No such file or directory
```
which indicates that variable substitution is incomplete for some reasons.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101116
base-commit: 76b3bfbb7a82b8aa0091bde5266978773428b91f
