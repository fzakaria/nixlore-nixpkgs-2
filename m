From: "putchar" <putchar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager 4.0.0 is broken
Date: Mon, 14 Mar 2022 18:26:25 +0000
Message-ID: <164150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164150
X-GitHub-Login: putchar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
virt-manager version is not buildable in nixpkgs/nixos-unstable branch as of now

```console
virt-manager> FileNotFoundError: [Errno 2] No such file or directory: 'xorriso'
virt-manager> TESTSUITE: Expected command to pass, but it didn't.
virt-manager> =========================== short test summary info ============================
virt-manager> FAILED tests/test_disk.py::test_disk_dir_searchable - AssertionError: assert ...
virt-manager> FAILED tests/test_cli.py::testCLI0001virt_install_many_devices - AssertionErr...
virt-manager> FAILED tests/test_cli.py::testCLI0118virt_install_osinfo_netinst_unattended
virt-manager> ================== 3 failed, 481 passed, 20 skipped in 21.17s ==================
error: builder for '/nix/store/mybg21hy22w4l8m8xc3w3gzgaazdcaqd-virt-manager-4.0.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/5sffnlx96480nqq6gb2pwsykxd3hxpnd-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/maqcafipjqjrfggj4ah72ij0i28bjm33-nixos-system-desktop-22.05.20220312.b0e141e.drv' failed to build
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. update your channel / flake to latest `nixos-unstable` branch
2. `nixos-rebuild build / switch / boot`

### Expected behavior
We should be able to build and install `virt-manager` properly


### Additional context
It seems this commit or other one could be the culprit 
https://github.com/NixOS/nixpkgs/commit/d713f47b99749f15441d447642169af6535c5258


### Notify maintainers
@lovesegfault perhaps you can help

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
19:20 $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.13, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(putchar): `""`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164150
