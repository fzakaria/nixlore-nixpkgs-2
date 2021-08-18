From: "FabianGD" <FabianGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.openapi-core: missing checkInput mock
Date: Wed, 18 Aug 2021 10:12:50 +0000
Message-ID: <134632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134632
X-GitHub-Login: FabianGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On the current nixpkgs-unstable (70dc433f2eb84cc7ed848a30feaa5aab5890d23c) channel, openapi-core fails in it's test suite as it is missing `mock` and therefore throws an ImportError:
```
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.9.6, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
rootdir: /private/tmp/nix-build-python3.9-openapi-core-0.14.2.drv-0/source, configfile: setup.cfg
collected 0 items / 1 error                                                    

==================================== ERRORS ====================================
________________________ ERROR collecting test session _________________________
/nix/store/ad19ya4siaxhz63w0m8xh97067iahks0-python3-3.9.6/lib/python3.9/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
<frozen importlib._bootstrap>:1030: in _gcd_import
    ???
<frozen importlib._bootstrap>:1007: in _find_and_load
    ???
<frozen importlib._bootstrap>:986: in _find_and_load_unlocked
    ???
<frozen importlib._bootstrap>:680: in _load_unlocked
    ???
/nix/store/j5pzxzq8d0hajf8l90f77vkbxg43vd41-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/assertion/rewrite.py:170: in exec_module
    exec(co, module.__dict__)
tests/integration/contrib/django/conftest.py:1: in <module>
    import mock
E   ModuleNotFoundError: No module named 'mock'
=========================== short test summary info ============================
ERROR  - ModuleNotFoundError: No module named 'mock'
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.04s ===============================
builder for '/nix/store/kdsghrgs4vn8kb39ka0nh1s87ffk1q10-python3.9-openapi-core-0.14.2.drv' failed with exit code 2
error: build of '/nix/store/kdsghrgs4vn8kb39ka0nh1s87ffk1q10-python3.9-openapi-core-0.14.2.drv' failed

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs
2. nix-channel --update
3. nix-shell -p python3Packages.openapi-core

### Expected behavior
`openapi-core` succeeds it's tests correctly.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(fabiangd): `"nixpkgs-21.11pre309233.70dc433f2eb"`
 - nixpkgs: `/Users/fabiangd/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python3Packages.openapi-core
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134632
