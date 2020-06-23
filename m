From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] searx: fix werkzeug.contrib import
Date: Tue, 23 Jun 2020 13:07:36 +0000
Message-ID: <91356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91356
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Building searx failed with the following error message:
```
tests.unit.test_webapp (unittest.loader._FailedTest) ... ERROR

======================================================================
ERROR: webapp (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: webapp
Traceback (most recent call last):
  File "/nix/store/jli50q24fvik6pfsnjs1jd90g3dy4p6y-python3-3.8.3/lib/python3.8/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/source/searx/webapp.py", line 50, in <module>
    from werkzeug.contrib.fixers import ProxyFix
ModuleNotFoundError: No module named 'werkzeug.contrib'


======================================================================
ERROR: test_webapp (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_webapp
Traceback (most recent call last):
  File "/nix/store/jli50q24fvik6pfsnjs1jd90g3dy4p6y-python3-3.8.3/lib/python3.8/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/source/tests/unit/test_webapp.py", line 5, in <module>
    from searx import webapp
  File "/build/source/searx/webapp.py", line 50, in <module>
    from werkzeug.contrib.fixers import ProxyFix
ModuleNotFoundError: No module named 'werkzeug.contrib'


======================================================================
ERROR: tests.unit.test_webapp (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: tests.unit.test_webapp
Traceback (most recent call last):
  File "/nix/store/jli50q24fvik6pfsnjs1jd90g3dy4p6y-python3-3.8.3/lib/python3.8/unittest/loader.py", line 436, in _find_test_path
    module = self._get_module_from_name(name)
  File "/nix/store/jli50q24fvik6pfsnjs1jd90g3dy4p6y-python3-3.8.3/lib/python3.8/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/source/tests/unit/test_webapp.py", line 5, in <module>
    from searx import webapp
  File "/build/source/searx/webapp.py", line 50, in <module>
    from werkzeug.contrib.fixers import ProxyFix
ModuleNotFoundError: No module named 'werkzeug.contrib'


----------------------------------------------------------------------
Ran 61 tests in 0.110s

FAILED (errors=3)
Test failed: <unittest.runner.TextTestResult run=61 errors=3 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=61 errors=3 failures=0>
builder for '/nix/store/844dfa093nh0g1913wd5njv6fqsr5w3h-searx-0.16.0.drv' failed with exit code 1
error: build of '/nix/store/844dfa093nh0g1913wd5njv6fqsr5w3h-searx-0.16.0.drv' failed
```
###### Things done

Applied the patch from upstream https://github.com/asciimoo/searx/pull/1831.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91356
base-commit: 21a21a422498c89d2c87ae07e390501318a5a9ea
