From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pythonPackages.mypy: 0.812 -> 0.910
Date: Wed, 14 Jul 2021 12:56:03 +0000
Message-ID: <130173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130173
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update `mypy` from version `0.812` to `0.910`.

Introduces new build-time dependencies on `types-toml` and `types-typed-ast` which are both added as Python modules. Unfortunately, building fails:
```
[...]
python3.8-mypy> mypy/modulefinder.py:436: error: Library stubs not installed for "toml" (or incompatible with Python 3.8)
python3.8-mypy> mypy/config_parser.py:10: error: Library stubs not installed for "toml" (or incompatible with Python 3.8)
python3.8-mypy> mypy/config_parser.py:10: note: Hint: "python3 -m pip install types-toml"
python3.8-mypy> mypy/config_parser.py:10: note: (or run "mypy --install-types" to install all missing stub packages)
python3.8-mypy> mypy/config_parser.py:10: note: See https://mypy.readthedocs.io/en/stable/running_mypy.html#missing-imports
python3.8-mypy> mypy/fastparse.py:109: error: Library stubs not installed for "typed_ast" (or incompatible with Python 3.8)
python3.8-mypy> mypy/fastparse.py:109: note: Hint: "python3 -m pip install types-typed-ast"
python3.8-mypy> mypy/fastparse2.py:57: error: Library stubs not installed for "typed_ast.ast27" (or incompatible with Python 3.8)
python3.8-mypy> mypy/fastparse2.py:68: error: Library stubs not installed for "typed_ast" (or incompatible with Python 3.8)
[...]
```
Building complains about missing stubs for `toml` and `typed-ast` although I added them to the `nativeBuildInputs`.

Maybe someone else has an idea why this is happening.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130173
base-commit: e3cdd952fdcbf2ff6181fd32d69d32a2ccb1daef
