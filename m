From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/hardware/cpu/x86/msr: init
Date: Wed, 04 Oct 2023 13:10:27 +0000
Message-ID: <258994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258994
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Introduces a new module at `nixos/modules/hardware/cpu/x86-msr.nix` which adds four regular options and one freeform option:

 - `hardware.cpu.x86.msr.enable`
 - `hardware.cpu.x86.msr.group`
 - `hardware.cpu.x86.msr.mode`
 - `hardware.cpu.x86.msr.owner`
 - `hardware.cpu.x86.msr.settings` (see [Nix RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md))

If enabled, it will:

 1. Add "msr" to the list of kernel modules to be loaded (with the parameters from `hardware.cpu.x86.msr.settings`).
 2. Create the group "msr", if `hardware.cpu.x86.msr.group == "msr"`.
 3. Add an udev rule for devices that match `SUBSYSTEM="msr"` to set owner/group/mode.

This is largely inspired by [`nixos/modules/hardware/cpu/intel-sgx.nix`](https://github.com/NixOS/nixpkgs/blob/9c5014c5d11c92d73bb3597e1baffab3fd3f3b57/nixos/modules/hardware/cpu/intel-sgx.nix) which is a little more complex.

For background information on MSRs and the kernel module, see:
 - [Model-Specific Register (Wikipedia)](https://en.wikipedia.org/wiki/Model-specific_register)
 - [Intel MSR Tools (GitHub)](https://github.com/intel/msr-tools) (discontinued), packaged as [`msr-tools`](https://github.com/NixOS/nixpkgs/blob/9c5014c5d11c92d73bb3597e1baffab3fd3f3b57/pkgs/os-specific/linux/msr-tools/default.nix).
 - [Reading and Writing Model Specific Registers (MSRs) in Linux (Intel Article)](https://www.intel.com/content/www/us/en/developer/articles/technical/software-security-guidance/best-practices/reading-writing-msrs-in-linux.html)
 - [`msr(4)`](https://man7.org/linux/man-pages/man4/msr.4.html)

I am planning to request the addition of packages (and respective modules) that make use of MSRs in the next weeks, so this is in preparation for:

 - [BenchExec (GitHub)](https://github.com/sosy-lab/benchexec), a framework for reliable benchmarking and resource measurement.
 - [CPU Energy Meter (GitHub)](https://github.com/sosy-lab/cpu-energy-meter), a tool for measuring energy consumption of Intel CPUs.
 - [`pqos-wrapper` (GitLab)](https://gitlab.com/sosy-lab/software/pqos-wrapper), an alternative command-line interface of [Intel PQoS](https://github.com/intel/intel-cmt-cat/tree/master/pqos) for the purpose of using it in BenchExec.

#### Security Note

Regular file permissions are not enough to actually open an msr device, the capability `CAP_SYS_RAWIO` (see [`capabilities(7)`](https://man7.org/linux/man-pages/man7/capabilities.7.html)) is required in addition (see [`msr_open` in Linux](https://github.com/torvalds/linux/blob/cbf3a2cb156a2c911d8f38d8247814b4c07f49a2/arch/x86/kernel/msr.c#L206-L222)). Further, to allow writes to these devices, the kernel parameter `msr.allow-writes=on` is required (which motivates `hardware.cpu.x86.msr.settings`).

## Things done

Tested the assertions locally, and I am using my machine with `hardware.cpu.x86.msr.enable = true`.

- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258994
base-commit: 9cbf28e806f152d3d03ab592af030ad72aa45bd8
