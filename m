From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Thu, 03 Jun 2021 09:41:19 +0000
Message-ID: <123972.c853736725@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-853736725
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that ati module is not properly removed given running tab completion, `ati_drivers_x11` appers.
```
[... /nixpkgs]$ nix eval .#linuxPackages_5_12.
Display all 106 possibilities? (y or n)
.#linuxPackages_5_12.__unfix__                 .#linuxPackages_5_12.evdi                      .#linuxPackages_5_12.mwprocapture              .#linuxPackages_5_12.r8125                     .#linuxPackages_5_12.tmon
.#linuxPackages_5_12.acpi_call                 .#linuxPackages_5_12.exfat-nofuse              .#linuxPackages_5_12.mxu11x0                   .#linuxPackages_5_12.r8168                     .#linuxPackages_5_12.tp_smapi
.#linuxPackages_5_12.akvcam                    .#linuxPackages_5_12.extend                    .#linuxPackages_5_12.ndiswrapper               .#linuxPackages_5_12.recurseForDerivations     .#linuxPackages_5_12.turbostat
.#linuxPackages_5_12.amdgpu-pro                .#linuxPackages_5_12.facetimehd                .#linuxPackages_5_12.netatop                   .#linuxPackages_5_12.rtl8192eu                 .#linuxPackages_5_12.tuxedo-keyboard
.#linuxPackages_5_12.anbox                     .#linuxPackages_5_12.fwts-efi-runtime          .#linuxPackages_5_12.nvidiaPackages            .#linuxPackages_5_12.rtl8723bs                 .#linuxPackages_5_12.usbip
.#linuxPackages_5_12.asus-wmi-sensors          .#linuxPackages_5_12.gcadapter-oc-kmod         .#linuxPackages_5_12.nvidia_x11                .#linuxPackages_5_12.rtl8812au                 .#linuxPackages_5_12.v4l2loopback
.#linuxPackages_5_12.ati_drivers_x11           .#linuxPackages_5_12.hid-nintendo              .#linuxPackages_5_12.nvidia_x11_beta           .#linuxPackages_5_12.rtl8814au                 .#linuxPackages_5_12.v86d
.#linuxPackages_5_12.batman_adv                .#linuxPackages_5_12.hyperv-daemons            .#linuxPackages_5_12.nvidia_x11_legacy340      .#linuxPackages_5_12.rtl8821au                 .#linuxPackages_5_12.vendor-reset
.#linuxPackages_5_12.bbswitch                  .#linuxPackages_5_12.intel-speed-select        .#linuxPackages_5_12.nvidia_x11_legacy390      .#linuxPackages_5_12.rtl8821ce                 .#linuxPackages_5_12.vhba
.#linuxPackages_5_12.bcc                       .#linuxPackages_5_12.isHardened                .#linuxPackages_5_12.nvidia_x11_vulkan_beta    .#linuxPackages_5_12.rtl8821cu                 .#linuxPackages_5_12.virtualbox
.#linuxPackages_5_12.bpftrace                  .#linuxPackages_5_12.isLibre                   .#linuxPackages_5_12.nvidiabl                  .#linuxPackages_5_12.rtl88x2bu                 .#linuxPackages_5_12.virtualboxGuestAdditions
.#linuxPackages_5_12.broadcom_sta              .#linuxPackages_5_12.isZen                     .#linuxPackages_5_12.oci-seccomp-bpf-hook      .#linuxPackages_5_12.rtl88xxau-aircrack        .#linuxPackages_5_12.wireguard
.#linuxPackages_5_12.callPackage               .#linuxPackages_5_12.isgx                      .#linuxPackages_5_12.odp-dpdk                  .#linuxPackages_5_12.rtlwifi_new               .#linuxPackages_5_12.x86_energy_perf_policy
.#linuxPackages_5_12.can-isotp                 .#linuxPackages_5_12.it87                      .#linuxPackages_5_12.openafs                   .#linuxPackages_5_12.rtw88                     .#linuxPackages_5_12.xpadneo
.#linuxPackages_5_12.chipsec                   .#linuxPackages_5_12.ixgbevf                   .#linuxPackages_5_12.openafs_1_8               .#linuxPackages_5_12.sch_cake                  .#linuxPackages_5_12.zenpower
.#linuxPackages_5_12.cpupower                  .#linuxPackages_5_12.jool                      .#linuxPackages_5_12.openafs_1_9               .#linuxPackages_5_12.stdenv                    .#linuxPackages_5_12.zfs
.#linuxPackages_5_12.cryptodev                 .#linuxPackages_5_12.kernel                    .#linuxPackages_5_12.openrazer                 .#linuxPackages_5_12.sysdig                    .#linuxPackages_5_12.zfsStable
.#linuxPackages_5_12.ddcci-driver              .#linuxPackages_5_12.kernelAtLeast             .#linuxPackages_5_12.perf                      .#linuxPackages_5_12.system76                  .#linuxPackages_5_12.zfsUnstable
.#linuxPackages_5_12.digimend                  .#linuxPackages_5_12.kernelOlder               .#linuxPackages_5_12.phc-intel                 .#linuxPackages_5_12.system76-acpi             
.#linuxPackages_5_12.dpdk                      .#linuxPackages_5_12.lttng-modules             .#linuxPackages_5_12.pktgen                    .#linuxPackages_5_12.system76-io               
.#linuxPackages_5_12.e1000e                    .#linuxPackages_5_12.mba6x_bl                  .#linuxPackages_5_12.ply                       .#linuxPackages_5_12.systemtap                 
.#linuxPackages_5_12.ena                       .#linuxPackages_5_12.mbp2018-bridge-drv        .#linuxPackages_5_12.prl-tools                 .#linuxPackages_5_12.tbs                       
```

Sure enough it fails to evaluate.
```
[... /nixpkgs]$ nix eval .#linuxPackages_5_12.ati_drivers_x11 
error: ati drivers are no longer supported by any kernel >=4.1
```

Even though `grep "./ati.nix" nixos/modules/module-list.nix` returns nothing.

Nixpkgs git commit ID:  `3cf17240f014282a1f40bc27e5fc7b21868f517a`
