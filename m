From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Sun, 02 Aug 2020 07:52:00 +0000
Message-ID: <94537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change dependent python version to 3.6-3.9
Change dependent widget toolkit to pyqt5
Add a wrapper so as to execute the application from `$out/bin`.
Maintainers needed.

###### Motivation for this change
pyspread 1.99.x depends on Python 3.6-3.9 and pyqt5 instead of Python 2.7, wxPython or pygtk. Some dependent packages have also dropped Python2 support.
A wrapper is made using `overrideAttrs` and `pythonFull.withPackages` to make it executable out of the box.

It is the first time for me to package a Python application (rewrite the expressions of a package) in nixpkgs.
There might be some better or more efficient ways to do so.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`) (Tested python36Packages.pyspread)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after) (The closure size of `pyspread` is now 706115728)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94537
base-commit: 94bee1090426c1aaee8e20cc5bbb1e30da86c792
