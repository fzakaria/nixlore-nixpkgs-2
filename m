From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lirc: plugin ftdi is missing (pkg-config in depsBuildBuild)
Date: Thu, 10 Nov 2022 18:14:24 +0000
Message-ID: <200566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200566
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In nixos-unstable (2022-11-10) the package lirc do not build the ftdi plugin. This plugin is availabe in nixos-22.05.

### Analysis

This issue was introduced with https://github.com/NixOS/nixpkgs/pull/190212, which moved package `pkg-config` from `nativeBuildInputs` to `depsBuildBuild`.
This move renamed the environment variable form `PKG_CONFIG_PATH` to `PKG_CONFIG_PATH_FOR_BUILD` and therefor the program `pkg-config` fails to find package `libftdi1` during configure phase:
```
checking for libftdi1 >= 1.0... no
```
Side note: Do we have a general problem with `pkg-config` in `depsBuildBuild`?

### Expected behavior

The lirc ftdi plugin is available.

### Solving attempts

Moving `pkg-config` from `depsBuildBuild` back to `nativeBuildInputs`, raises following error:
```
python-pkg/lirc/_client.c:1:10: fatal error: Python.h: No such file or directory
    1 | #include <Python.h>
      |          ^~~~~~~~~~
```
The move does not raise an error with lirc version 0.10.2, which is currently available as PR https://github.com/NixOS/nixpkgs/pull/200558.

### Notify maintainers

@SuperSandro2000 , @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200566
