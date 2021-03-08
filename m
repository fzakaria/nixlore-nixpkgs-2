From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yubikey-neo-manager: drop
Date: Mon, 08 Mar 2021 09:44:37 +0000
Message-ID: <115395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115395
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Get rid of Python 2: https://github.com/NixOS/nixpkgs/issues/101964.

Running `neoman` produces
```
Traceback (most recent call last):
  File "/nix/store/3viwpjs3i7w7f81pqf9haxxhyi2bbar2-python2.7-yubikey-neo-manager-1.4.0/bin/.neoman-wrapped", line 6, in <module>
    from neoman.__main__ import main
  File "/nix/store/3viwpjs3i7w7f81pqf9haxxhyi2bbar2-python2.7-yubikey-neo-manager-1.4.0/lib/python2.7/site-packages/neoman/__main__.py", line 31, in <module>
    import neoman.qt_resources
  File "/nix/store/3viwpjs3i7w7f81pqf9haxxhyi2bbar2-python2.7-yubikey-neo-manager-1.4.0/lib/python2.7/site-packages/neoman/qt_resources.py", line 10, in <module>
    from PySide import QtCore
ImportError: libpyside-python2.7.so.1.2: cannot open shared object file: No such file or directory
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
GitHub: https://github.com/NixOS/nixpkgs/pull/115395
base-commit: 6692b32105610b17efa5a00d8e5e87fd4be49734
