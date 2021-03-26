From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.llfuse fails to build on Darwin
Date: Fri, 26 Mar 2021 07:08:13 +0000
Message-ID: <117665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117665
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
borgbackup fails to build on unstable.
I've included the stacktrace.
It looks related to llfuse.
I'm on darwin but I'm not sure it's related.
I'm currently trying to build llfuse on nixpkgs master to verify the problem.

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Additional context**
stacktrace
```
warning: Git tree '/Users/raphael/.dotfiles' is dirty
error: --- Error --- nix-daemon
builder for '/nix/store/naxs86vlf9jjc703q29n8adzfv4rwhz8-python3.8-llfuse-1.3.8.drv' failed with exit code 2; last 10 log lines:
  test/util.py:36
    /private/tmp/nix-build-python3.8-llfuse-1.3.8.drv-0/llfuse-1.3.8/test/util.py:36: PytestUnknownMarkWarning: Unknown pytest.mark.uses_fuse - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/mark.html
      return pytest.mark.uses_fuse()

  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  ERROR test/test_api.py
  ERROR test/test_fs.py
  !!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
  ================== 3 deselected, 1 warning, 2 errors in 2.29s ==================
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/lqlaf9yczs3mx1bjlh8r15ccrcdkzkj6-borgbackup-1.1.16.drv' failed to build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/1aw5nhd0kmz5qyb2nh1y9mv1wlgy23d0-system-applications.drv' failed to build
error: --- Error ------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/ghdm3zi57s56b25mqiac1p2fk8mski21-darwin-system-21.05.20210325.c0e8818+darwin4.1a76093.drv' failed to build
```

**Notify maintainers**
@flokli @dotlambda @globin 
@bjornfor 

Sorry if I'm pinging too many people.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117665
