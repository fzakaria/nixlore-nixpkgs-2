From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux-libre: fix build and unmark as broken
Date: Wed, 06 Oct 2021 19:46:38 +0000
Message-ID: <140796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140796
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This was disabled because some patch failed to apply, but that issue seems to have been fixed with more recent nixpkgs revisions. Without setting the `gnu{,1}` prefixes, you get the following (extremely handy) error message on versions < 5.14:
```
Error: modDirVersion 5.10.70-gnu specified in the Nix expression is wrong, it should be: 5.10.70-gnu1
```
###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxKernel.packages.linux_libre.anbox
- linuxKernel.packages.linux_libre.ixgbevf
- linuxKernel.packages.linux_libre.mxu11x0
- linuxKernel.packages.linux_libre.ndiswrapper
- linuxKernel.packages.linux_libre.phc-intel
- linuxKernel.packages.linux_libre.r8125
- linuxKernel.packages.linux_libre.rtl8723bs
- linuxKernel.packages.linux_libre.sch_cake
- linuxKernel.packages.linux_libre.tbs

  2 packages failed to build:

- linuxKernel.packages.linux_libre.amdgpu-pro # I'm not entirely sure why, needs some investigating.
- linuxKernel.packages.linux_libre.nvidia_x11_legacy340

  70 packages built:

- linux-libre
- linuxKernel.packages.linux_libre.acpi_call
- linuxKernel.packages.linux_libre.akvcam
- linuxKernel.packages.linux_libre.apfs
- linuxKernel.packages.linux_libre.asus-wmi-sensors
- linuxKernel.packages.linux_libre.batman_adv
- linuxKernel.packages.linux_libre.bbswitch
- linuxKernel.packages.linux_libre.bcc
- linuxKernel.packages.linux_libre.bpftrace
- linuxKernel.packages.linux_libre.broadcom_sta
- linuxKernel.packages.linux_libre.can-isotp
- linuxKernel.packages.linux_libre.chipsec
- linuxKernel.packages.linux_libre.cryptodev
- linuxKernel.packages.linux_libre.ddcci-driver
- linuxKernel.packages.linux_libre.digimend
- linuxKernel.packages.linux_libre.dpdk-kmods
- linuxKernel.packages.linux_libre.ena
- linuxKernel.packages.linux_libre.evdi
- linuxKernel.packages.linux_libre.facetimehd
- linuxKernel.packages.linux_libre.fwts-efi-runtime
- linuxKernel.packages.linux_libre.gcadapter-oc-kmod
- linuxKernel.packages.linux_libre.hid-nintendo
- linuxKernel.packages.linux_libre.isgx
- linuxKernel.packages.linux_libre.it87
- linuxKernel.packages.linux_libre.jool
- linuxKernel.packages.linux_libre.kvmfr
- linuxKernel.packages.linux_libre.lttng-modules
- linuxKernel.packages.linux_libre.mba6x_bl
- linuxKernel.packages.linux_libre.mbp2018-bridge-drv
- linuxKernel.packages.linux_libre.mwprocapture
- linuxKernel.packages.linux_libre.netatop
- linuxKernel.packages.linux_libre.nvidia_x11
- linuxKernel.packages.linux_libre.nvidia_x11_beta
- linuxKernel.packages.linux_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_libre.nvidiabl
- linuxKernel.packages.linux_libre.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_libre.openafs
- linuxKernel.packages.linux_libre.openafs_1_9
- linuxKernel.packages.linux_libre.openrazer
- linuxKernel.packages.linux_libre.r8168
- linuxKernel.packages.linux_libre.rtl8188eus-aircrack
- linuxKernel.packages.linux_libre.rtl8192eu
- linuxKernel.packages.linux_libre.rtl8812au
- linuxKernel.packages.linux_libre.rtl8814au
- linuxKernel.packages.linux_libre.rtl8821au
- linuxKernel.packages.linux_libre.rtl8821ce
- linuxKernel.packages.linux_libre.rtl8821cu
- linuxKernel.packages.linux_libre.rtl88x2bu
- linuxKernel.packages.linux_libre.rtl88xxau-aircrack
- linuxKernel.packages.linux_libre.rtlwifi_new
- linuxKernel.packages.linux_libre.rtw89
- linuxKernel.packages.linux_libre.sysdig
- linuxKernel.packages.linux_libre.system76
- linuxKernel.packages.linux_libre.system76-acpi
- linuxKernel.packages.linux_libre.system76-io
- linuxKernel.packages.linux_libre.systemtap
- linuxKernel.packages.linux_libre.tp_smapi
- linuxKernel.packages.linux_libre.tuxedo-keyboard
- linuxKernel.packages.linux_libre.v4l2loopback
- linuxKernel.packages.linux_libre.v86d
- linuxKernel.packages.linux_libre.veikk-linux-driver
- linuxKernel.packages.linux_libre.vendor-reset
- linuxKernel.packages.linux_libre.vhba
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualboxGuestAdditions
- linuxKernel.packages.linux_libre.xmm7360-pci
- linuxKernel.packages.linux_libre.xpadneo
- linuxKernel.packages.linux_libre.zenpower
- linuxKernel.packages.linux_libre.zfs (linuxKernel.packages.linux_libre.zfsUnstable)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140796
base-commit: 3edaee3ccfdef8b9b33fd04a7ab51dfc455a25ed
