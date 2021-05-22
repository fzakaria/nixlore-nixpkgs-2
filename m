From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] setuptoolsCheckHook: deprecate
Date: Sat, 22 May 2021 10:01:44 +0000
Message-ID: <124002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## buildPythonPackage: deprecate setuptoolsCheckHook (setup.py invoked tests)

This removes setuptoolsCheckHook and replaces it with pytestCheckHook

###### Motiavtion for this change
 - setup.py invoked tests are officially deprecated.
 - Not needing setup.py for tests anymore will make it easier to separate builds and tests more cleanly, since we only need to keep the `tests` directory.
 - optimize build performance

###### Things done
- introduce a new pytest package `bootstrapped-pytest` which doesn't depend on any other python package in nixpkgs
- change `pytestCheckHook` to use the new bootstrapped-pytest package.
- change `pytestCheckHook` to execute tests in parallel by default.
- replace all usage of `setuptoolsCheckHook` with `pytestCheckHook`
- fixup some packages which broke by this change

###### Implementation details
- pytestCheckHook does not propagate the pytest package anymore but instead temporarily adds it to the PYTHONPATH.
- pytestCheckHook now offers an argument `enforcedPythonPackages`. The packages passed there will temporarily be prepended to the PYTHONPATH while running the tests. This can be utilized to use another pytest version or to add test time dependencies without polluting the build environment.
- It is not allowed anymore to have `doCheck = true` while running 0 tests.

###### Breakages
This change breaks quite a bunch of python packages, mainly because those packages:
 - have `doCheck = true` set while not providing any tests
 - contain tests relying on some stuff happening in `setup.py` and a normal `pytest` with default settings fails
   (can be fixed by overriding the `checkPhase` with `python setup.py test`)
 - tests fail when executed in parallel
   (can be fixed by passing `-n 0` to pytest)
 - have missing build/check inputs since the hook doesn't propagate its dependencies anymore

I already fixed as much packages as possible, but it has gotten to a point were I'd need a hydra to find breakages more efficiently.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124002
base-commit: 73ca6652d1b00fa10fa9766fbca01fe032883842
