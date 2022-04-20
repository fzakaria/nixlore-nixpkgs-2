From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] breitbandmessung: fix build and OS detection workaround
Date: Wed, 20 Apr 2022 11:41:42 +0000
Message-ID: <169430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169430
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This fixes two issues for the `breitbandmessung` build:
- a build time issue introduced by 7b9fd5d1c9802131ca0a01ff08a3ff64379d2df4, see #166086
- a runtime issue introduced by bae181d3f0f453d9a23cf5e899c2cb0f96e91fef, see #166132

The build time problem is avoided by ignoring the bundled Electron binary and using the nixpkgs build. This reduces the dependencies of this derivation a lot and avoids the manual ELF patching of selective files.
To use the nixpkgs Electron version I needed to `patchelf` the `chrome_crashpad_handler` binary, which is used by `breitbandmessung` for crash reporting. Otherwise the binary would fail to execute and Electron would crash:
```log
FATAL:double_fork_and_exec.cc(131) execv /nix/store/v7awas2rkilb4i9y5xwy378ddzdpp12i-electron-16.2.1/lib/electron/chrome_crashpad_handler: No such file or directory (2)
traps: .electron-wrapp[1015] trap int3 ip:558abe532ec3 sp:7ffce4247a90 error:0 in .electron-wrapped[558abb619000+6a13000]
systemd[1]: Created slice Slice /system/systemd-coredump.
systemd[1]: Started Process Core Dump (PID 1016/UID 0).
systemd-coredump[1017]: Process 1015 (.electron-wrapp) of user 1000 dumped core.
```
While not strictly necessary, I also used `patchelf` to fix the `chrome-sandbox` interpreter. The binary itself is pretty useless, because without `suid` or `root` privileges it does nothing, but at least it can now be executed.

The OS detection is workaround is fixed by moving the fake data into the used Node module itself, as there is no other way to influence the output of the used module (`bizzby-lsb-release`).

Fixes #166086
Fixes #166132
See also #166118

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
    `breitbandmessung.tests`
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169430
base-commit: fc1ba1be4ee5a7175b1116b04336c0f535cdde90
