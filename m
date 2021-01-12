From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python36Packages.cffi: build is broken
Date: Tue, 12 Jan 2021 03:54:26 +0000
Message-ID: <109079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109079
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`python36Packages.cffi` doesn't build.

**To Reproduce**
Steps to reproduce the behavior:

Check out nixpkgs master (currently 1e678a98d56003bb73e7fb22bcae7eeff0bc699e) and run `nix build python36Packages.cffi`. Observe the following output:

```
$ nix build -f. python36Packages.cffi
builder for '/nix/store/jd8fm9kgavyi70wr5316hhvnl1rli681-python3.6-cffi-1.14.4.drv' failed with exit code 1; last 10 log lines:
  FAILED testing/cffi0/test_function.py::TestFunction::test_missing_function - ...
  FAILED testing/cffi0/test_function.py::TestFunction::test_wraps_from_stdlib
  FAILED testing/cffi0/test_function.py::TestFunction::test_stdcall_only_on_windows
  FAILED testing/cffi0/test_function.py::TestFunction::test_dir_on_dlopen_lib
  FAILED testing/cffi0/test_parsing.py::test_simple - OSError: ctypes.util.find...
  FAILED testing/cffi0/test_parsing.py::test_remove_comments - OSError: ctypes....
  FAILED testing/cffi0/test_parsing.py::test_remove_line_continuation_comments
  FAILED testing/cffi0/test_parsing.py::test_line_continuation_in_defines - OSE...
  FAILED testing/cffi0/test_unicode_literals.py::test_dlopen - OSError: ctypes....
  = 32 failed, 1906 passed, 98 skipped, 1 deselected, 4 xfailed, 207 warnings in 286.78s (0:04:46) =
[0 built (1 failed), 53 copied (119.0 MiB), 21.8 MiB DL]
error: build of '/nix/store/jd8fm9kgavyi70wr5316hhvnl1rli681-python3.6-cffi-1.14.4.drv' failed
```

**Expected behavior**
Package should build.

**Notify maintainers**
Pinging maintainers @domenkozar and @LnL7.

**Metadata**
The result of running `nix-shell -p nix-info --run "nix-info -m"`:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.85, NixOS, 20.09.2382.ca119749d86 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2382.ca119749d86"`
 - channels(fs): `"nixpkgs-21.03pre259722.a60a1340b7d"`
 - nixpkgs: `/home/kini/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python36Packages.cffi
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109079
