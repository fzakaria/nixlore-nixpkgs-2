From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.8-rednose-1.3.0 fails to build
Date: Sat, 11 Jul 2020 19:21:01 +0000
Message-ID: <92956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92956
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`python3.8-rednose-1.3.0` fails to build. The issue appears to be with failing tests.

**To Reproduce**
Steps to reproduce the behavior:
``` sh
nix-env -f . --no-build-output -iA pkgs.python3Packages.rednose
```
results in:
```
builder for '/nix/store/00180vb3bg31d6k5y5g530nsjci16xr7-python3.8-rednose-1.3.0.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/vlmz2mfdagyr67l4jxyyaqb0h4p5amkw-python3-3.8.3/lib/python3.8/multiprocessing/connection.py", line 383, in _recv
      raise EOFError
  EOFError

  ----------------------------------------------------------------------
  Ran 6 tests in 3.778s

  FAILED (errors=6)
  Test failed: <unittest.runner.TextTestResult run=6 errors=6 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=6 errors=6 failures=0>
error: build of '/nix/store/00180vb3bg31d6k5y5g530nsjci16xr7-python3.8-rednose-1.3.0.drv' failed
```
**Expected behavior**
The build is successful

**Notify maintainers**

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(matt): `"darwin, home-manager"`
 - channels(root): `"nixpkgs-20.09pre232906.57568628bef"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92956
