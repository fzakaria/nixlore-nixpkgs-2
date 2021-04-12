From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.tables: fix usage, add tests
Date: Mon, 12 Apr 2021 19:05:46 +0000
Message-ID: <119258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119258
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

While trying to open a HDF5 file via ``python3Packages.pandas``, realized that pandas' HDF5 functionality was broken b/c ``python3Packages.tables`` wasn't importing.

The main failure I was having was due to setuptools not being installed at runtime (couldn't import ``pkg_resources``), but also noticed that tests weren't being run.
Trying to run the tests found that ``tables`` wasn't compatible with ``hdf5 v1.10.7`` (https://github.com/PyTables/PyTables/issues/845). ``tables`` seems to be the only package using ``hdf5_1_10`` (https://github.com/NixOS/nixpkgs/blob/311ceed827f531f88f46222920cd1ebb2c101f73/pkgs/top-level/python-packages.nix#L8232-L8239), so maybe we just revert the version of ``hdf5_1_10`` to ``v1.10.5``?

**I know this probably needs a little bit of work/cleanup, just wanted to get some opinions on this.**

Things tried:
* [x] building tables with hdf v1.12.X (latest in master). Produces a segfault
* [x] building tables with hdf5 v1.10.7. See https://github.com/PyTables/PyTables/issues/845.
* [x] building tables with hdf5 v1.10.6. This didn't work, but I don't remember exact issue. _Edit: this does work when combined with the other test fixes_
* [x] building tables with hdf5 v1.10.5. This did work.

Improvements:
* Update website address to HTTPS
* Add ``pythonImportsCheck``
* Run tests (via ``pytestCheckHook``)
* Add myself as maintainer

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119258
base-commit: 5ba2e4e9c65d32ea3d7def475655227a3835d2dc
