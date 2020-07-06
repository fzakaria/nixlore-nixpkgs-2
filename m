From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2Packages.flask-assets fails to build
Date: Mon, 06 Jul 2020 09:28:07 +0000
Message-ID: <92436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92436
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`flask-assets` does not build because of a test failure in the check phase.

**To Reproduce**
Steps to reproduce the behavior:
1. Checkout nixpkgs (`d56c5bdc415efd686147717634f3348c75ed4d95` reproduced locally)
2. `nix-build -A pythonPackages.flask_assets`

**Expected behavior**
`flask-assets` to build correctly.

**Additional context**
Error log:
```
======================================================================
FAIL: tests.test_integration.TestUrlAndDirectory.test_directory_auto
Test how we resolve file references through the Flask static
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/jcgkbv6ivkw9x9v3409bxsgli3xmfv57-python2.7-nose-1.3.7/lib/python2.7/site-packages/nose/case.py", line 197, in runTest
    self.test(*self.arg)
  File "/build/Flask-Assets-2.0/tests/test_integration.py", line 69, in test_directory_auto
    assert get_all_bundle_files(Bundle('foo'), self.env) == ['/foo']
AssertionError

----------------------------------------------------------------------
Ran 29 tests in 0.218s

FAILED (failures=1)
Test failed: <unittest.runner.TextTestResult run=29 errors=0 failures=1>
error: Test failed: <unittest.runner.TextTestResult run=29 errors=0 failures=1>
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix-build
error: --- Error --- nix-daemon
builder for '/nix/store/sp99bmj2lzpz2pdnrsd0cib1h8hg5pvk-python2.7-Flask-Assets-2.0.drv' failed with exit code 1; last 10 log lines:
    File "/build/Flask-Assets-2.0/tests/test_integration.py", line 69, in test_directory_auto
      assert get_all_bundle_files(Bundle('foo'), self.env) == ['/foo']
  AssertionError

  ----------------------------------------------------------------------
  Ran 29 tests in 0.218s

  FAILED (failures=1)
  Test failed: <unittest.runner.TextTestResult run=29 errors=0 failures=1>
  error: Test failed: <unittest.runner.TextTestResult run=29 errors=0 failures=1>
```
**Notify maintainers**
@abbradar

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.6, NixOS, 20.09.20200628.595a3d1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200622_334e26b`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - pythonPackages.flask_assets
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92436
