From: "xin3liang" <xin3liang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DPDK building fails on arm64
Date: Tue, 11 Jan 2022 09:59:51 +0000
Message-ID: <154492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154492
X-GitHub-Login: xin3liang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
DPDK building fails on arm64.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ``$ nix-build -A dpdk``

### Expected behavior
Build success

### Additional context
```console
$ nix-build -A dpdk
...
Compiler for C supports arguments -Wno-missing-field-initializers: YES
Program /build/dpdk-21.02/config/arm/armv8_machine.py found: YES (/build/dpdk-21.02/config/arm/armv8_machine.py)

config/arm/meson.build:445:4: ERROR: Problem encountered: Error when getting Arm Implementer ID and part number.

A full log can be found at /build/dpdk-21.02/build/meson-logs/meson-log.txt
error: builder for '/nix/store/mincq33z7w6dhvilqmv0h1nhf59qg9na-dpdk-21.02.drv' failed with exit code 1
```
config/arm/meson.build reelate code
```
437             detect_vendor = find_program(join_paths(meson.current_source_dir(),
438                                                     'armv8_machine.py'))
439             cmd = run_command(detect_vendor.path())
440             if cmd.returncode() == 0
441                 cmd_output = cmd.stdout().to_lower().strip().split(' ')
442                 implementer_id = cmd_output[0]
443                 part_number = cmd_output[3]
444             else
445                 error('Error when getting Arm Implementer ID and part number.')
446             endif
```
File armv8_machine.py
```
 1 #!/usr/bin/env python3
  2 # SPDX-License-Identifier: BSD-3-Clause
  3 # Copyright(c) 2017 Cavium, Inc
  4
  5 ident = []
  6 fname = '/sys/devices/system/cpu/cpu0/regs/identification/midr_el1'
  7 with open(fname) as f:
  8     content = f.read()
  9
 10 midr_el1 = (int(content.rstrip('\n'), 16))
 11
 12 ident.append(hex((midr_el1 >> 24) & 0xFF))  # Implementer
 13 ident.append(hex((midr_el1 >> 20) & 0xF))   # Variant
 14 ident.append(hex((midr_el1 >> 16) & 0XF))   # Architecture
 15 ident.append(hex((midr_el1 >> 4) & 0xFFF))  # Primary Part number
 16 ident.append(hex(midr_el1 & 0xF))           # Revision
 17
 18 print(' '.join(ident))
```
```console
$ /nix/store/9akqxpvd20pc527zx8r0p2zy42kaj33m-source/dpdk/config/arm/armv8_machine.py
0x43 0x1 0xf 0xaf 0x1
$ echo $?
0

```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.0-90-generic, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(ubuntu): `"nixpkgs-22.05pre345162.81f05d871fa"`
 - nixpkgs: `/home/ubuntu/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154492
