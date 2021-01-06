From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bolt tests fail locally
Date: Wed, 06 Jan 2021 14:39:06 +0000
Message-ID: <108587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108587
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I cannot build bolt locally (something I've ran multiple times into lately if I happened to rebuild my system before hydra finished). `test-common` and `test-journal` both fail for me when building locally. Relevant output:

```
> nix-build --check -A bolt
[...]
The output from the failed tests:

 2/52 test-common                          FAIL           0.26s (killed by signal 6 SIGABRT)

--- command ---
14:25:57 /tmp/nix-build-bolt-0.9.drv-0/source/build/test-common -m quick
--- stdout ---
# random seed: R02S76cc6f08e063d06fa2067b469a537531
1..33
# Start of common tests
ok 1 /common/enums
ok 2 /common/error
ok 3 /common/flags
ok 4 /common/rng
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
ok 5 /common/fs
ok 6 /common/str
ok 7 /common/time
# Start of dbus tests
ok 8 /common/dbus/interface_info_find
ok 9 /common/dbus/interface_info_lookup
# End of dbus tests
# Start of io tests
ok 10 /common/io/errors
ok 11 /common/io/verify
ok 12 /common/io/file_write_all
Bail out! ERROR:../tests/test-common.c:1024:test_io_copy_bytes: assertion failed (error == NULL): error while copying data: Invalid argument (g-io-error-quark, 13)
--- stderr ---
**
ERROR:../tests/test-common.c:1024:test_io_copy_bytes: assertion failed (error == NULL): error while copying data: Invalid argument (g-io-error-quark, 13)
-------

 9/52 test-journal                         FAIL           0.18s (killed by signal 6 SIGABRT)

--- command ---
14:25:57 /tmp/nix-build-bolt-0.9.drv-0/source/build/test-journal -m quick
--- stdout ---
# random seed: R02S73644e45844ee417b987f70bb1a7ba79
1..6
# Start of journal tests
# GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
ok 1 /journal/object
ok 2 /journal/create
ok 3 /journal/ops
Bail out! ERROR:../tests/test-journal.c:329:test_journal_diff: assertion failed (err == NULL): error while copying data: Invalid argument (g-io-error-quark, 13)
--- stderr ---
**
ERROR:../tests/test-journal.c:329:test_journal_diff: assertion failed (err == NULL): error while copying data: Invalid argument (g-io-error-quark, 13)
-------


Summary of Failures:

 2/52 test-common                          FAIL           0.26s (killed by signal 6 SIGABRT)
 2/52 test-common                          FAIL           0.26s (killed by signal 6 SIGABRT)
 9/52 test-journal                         FAIL           0.18s (killed by signal 6 SIGABRT)
 9/52 test-journal                         FAIL           0.18s (killed by signal 6 SIGABRT)
 ```

I cannot reproduce it when building directly from source however, both `test-common` and test-journal` pass in full.
```
> ninja -C build test
ninja: Entering directory `build'
[0/1] Running all tests.
 1/17 test-auth     OK             0.02s
 2/17 test-common   OK             0.14s
 3/17 test-glue     OK             0.03s
 4/17 test-unix     OK             0.02s
 5/17 test-device   OK             0.04s
 6/17 test-exported OK             0.04s
 7/17 test-logging  OK             0.04s
 8/17 test-store    OK             0.05s
 9/17 test-journal  OK             0.09s
10/17 test-watchdog OK             0.02s
11/17 test-self     OK             0.01s
12/17 test-guard    OK             0.02s
13/17 test-reaper   OK             0.53s
14/17 test-wire     OK             0.01s
15/17 test-power    OK             0.07s
16/17 test-sysfs    OK             0.07s
17/17 test-udev     OK             0.04s
```

This is true for both 0.9, 0.9.1 and latest master - building 0.9/0.9.1 via nix-build fails in tests every time (with/without sandboxing) - so I'm not keen on opening this upstream yet. I'm not familiar enough with how to debug build in nix so I've not been able to dig deeper, but happy to try figuring it out further with some pointers.

**To Reproduce**
1. Attempt to build bolt on a similarly configured system to mine
2. See repeated failure in tests despite hydra later succeeding

**Expected behavior**
Tests pass/tests are disabled.

**Screenshots**
N/A

**Additional context**
My system config (building fails on all devices there): https://github.com/maxeaubrey/systems

**Notify maintainers**
@callahad

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
nix-shell -p nix-info --run "nix-info -m"                                                 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.2, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-maxine, home-manager"`
 - channels(maxine): `"home-manager"`
 - nixpkgs: `/var/run/current-system/systems/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: bolt
# a list of nixos modules affected by the problem
module: bolt
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108587
