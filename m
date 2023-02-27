From: "ksenia-portu" <ksenia-portu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: latest kernel - 6.2.0 is crashing
Date: Mon, 27 Feb 2023 10:53:53 +0000
Message-ID: <218595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218595
X-GitHub-Login: ksenia-portu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### latest kernel - 6.2.0 is crashing
With latest kernel `6.1.12` it was fine, but after `nix flake update`, latest kernel - `6.2.0`,
this version of kernel after launching the system gives:
greyish screen with mouse pointer which doesn't move.

machine - lenovo p1 g4,
logs:
journalctl -b 82d01e1ee36e494181ac995a90e0760
```
kernel: microcode: microcode updated early to revision 0x42, date = 2022-06-28
kernel: Linux version 6.2.0 (nixbld@localhost) (gcc (GCC) 12.2.0, GNU ld (GNU Binutils) 2.40) #1-NixO>
kernel: Command line: initrd=\efi\nixos\k5216zv6vaf3659453nifp802pmb69x8-initrd-linux-6.2-initrd.efi >
kernel: x86/split lock detection: #AC: crashing the kernel on kernel split_locks and warning on user->
kernel: x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
kernel: x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
kernel: x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
kernel: x86/fpu: Supporting XSAVE feature 0x020: 'AVX-512 opmask'

kernel: ENERGY_PERF_BIAS: Set to 'normal', was 'performance'

kernel: ACPI BIOS Error (bug): Failure creating named object [\_SB.PC00.SAT0.PRT0.PWRG], AE_ALREADY_E>
kernel: fbcon: Taking over console
kernel: ACPI Error: AE_ALREADY_EXISTS, During name lookup/catalog (20221020/psobject-220)
kernel: ACPI: 16 ACPI AML tables successfully acquired and loaded
kernel: ACPI: EC: EC started
kernel: ACPI: EC: interrupt blocked
kernel: ACPI: EC: EC_CMD/EC_SC=0x66, EC_DATA=0x62
kernel: ACPI: EC: Boot ECDT EC used to handle transactions
kernel: ACPI: [Firmware Bug]: BIOS _OSI(Linux) query ignored
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. boot.kernelPackages = pkgs.linuxPackages_latest;
2. nix flake update
3. reboot now

### Expected behavior
The launch of the system is expected.

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 23.05 (Stoat), 23.05.20230219.a1291d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(ksenia): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/is6r1f26rhs76n9shr32pgzy36ndxnkg-source`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218595
