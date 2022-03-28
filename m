From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: move deprecations to alias overlay
Date: Mon, 28 Mar 2022 17:18:14 +0000
Message-ID: <166111.c1080932412@nixpkgs.nixlore.dev>
In-Reply-To: <166111@nixpkgs.nixlore.dev>
References: <166111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166111#issuecomment-1080932412
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this properly removes the linux 4.4 packages:

```
$ nix-env --option system x86_64-linux -f /home/jon/.cache/nixpkgs-review/pr-166111-3/nixpkgs -qaP --xml --out-path --show-trace --meta
99 packages removed:
acpi-call (†1.2.2-4.9.309) akvcam (†1.2.2) amdgpu-pro (†21.30) anbox-modules (†2020-06-14-4.9.309) apfs-unstable (†2021-09-21-4.9.309) asus-ec-sensors-unstable (†2021-12-16-4.9.309) asus-wmi-sensors-unstable (†2019-11-07-4.9.309) batman-adv (†2021.4-4.9.309) bbswitch (†0.8-4.9.309) broadcom-sta (†6.30.223.271-4.9.309) can-isotp (†20200910) chipsec (†1.8.1) cpupower (†4.9.309) cryptodev-linux (†1.12-4.9.309) ddcci-driver (†4.9.309-0.4.2) dddvb (†0.9.38-pre.4) digimend-unstable (†2019-06-18) dpdk (†21.11-4.9.309) dpdk-kmods (†2021-04-21) e1000e (†3.8.4-4.9.309) ena (†2.5.0-4.9.309) evdi (†1.10.0) exfat-nofuse (†2020-04-15-4.9.309) facetimehd-unstable (†2020-04-16-4.9.309) fwts-efi-runtime (†21.07.00-4.9.309) gcadapter-oc-kmod (†1.4) hid-nintendo (†3.2) hyperv-daemons (†4.9.309) isgx (†2.14-4.9.309) it87 (†2018-08-14-4.9.309) ixgbevf (†4.6.1-4.9.309) jool (†4.1.7-4.9.309) kvmfr-B5.0.1 (†) liquidtux-unstable (†2021-12-16-4.9.309) lttng-modules (†4.9.309-2.13.2) mba6x_bl-unstable (†2016-12-08) mbp2018-bridge-drv (†2020-01-31) mwprocapture (†1.3.0.4236-4.9.309) mxu11x0 (†4.1-4.9.309) ndiswrapper (†1.63-4.9.309) netatop (†4.9.309-3.1) nvidia-x11 (†340.108-4.9.309) nvidia-x11 (†390.147-4.9.309) nvidia-x11 (†455.46.04-4.9.309) nvidia-x11 (†470.94-4.9.309) nvidia-x11 (†510.39.01-4.9.309) nvidia-x11 (†510.60.02-4.9.309) nvidiabl (†2020-10-01-4.9.309) openafs (†1.8.8.1-4.9.309) openafs (†1.9.1-4.9.309) openrazer (†3.1.0-4.9.309) perf-linux (†4.9.309) ply (†2.1.1-e25c913) prl-tools (†12.2.1-41615) r8125 (†9.004.01) r8168 (†4.9.309-8.048.03) rr-zen_workaround (†2020-09-22) rtl8188eus-aircrack (†4.9.309-unstable-2021-05-04) rtl8189es (†4.9.309-2021-10-01) rtl8192eu (†4.9.309-4.4.1.20220313) rtl8723bs (†4.9.309-2017-04-06) rtl8812au (†4.9.309-5.9.3.2.20210427) rtl8814au (†4.9.309-unstable-2022-02-21) rtl8821au (†4.9.309-unstable-2022-03-08) rtl8821ce (†4.9.309-unstable-2021-11-19) rtl8821cu (†4.9.309-unstable-2022-03-08) rtl88x2bu (†4.9.309-unstable-2022-02-22) rtl88xxau-aircrack (†4.9.309-37e27f) rtw88-unstable (†2021-04-19) rtw89-unstable (†2021-10-21) sch_cake-unstable (†2017-07-16) sysdig (†0.28.0) system76-acpi-module (†1.0.2-4.9.309) system76-io-module (†1.0.1-4.9.309) system76-module (†1.0.13-4.9.309) system76-power (†1.1.20) systemtap (†4.9.309-4.5) tbs (†2018.04.18-4.9.309) tmon (†4.9.309) tp_smapi (†0.43-4.9.309) turbostat (†4.9.309) usbip-linux (†4.9.309) v4l2loopback-unstable (†2021-07-13-4.9.309) v86d (†0.1.10-4.9.309) veikk-linux-driver (†2.0) vendor-reset-unstable (†2021-02-16-4.9.309) vhba (†20211218) virtio_vmmci (†) VirtualBox-GuestAdditions (†6.1.30-4.9.309) virtualbox-modules (†6.1.30-4.9.309) vm-tools (†5.15.32) vmm_clock (†) wireguard (†1.0.20210606) x86_energy_perf_policy (†4.9.309) xmm7360-pci-unstable (†2021-07-19) xpadneo (†0.9.1) zenpower (†0.1.13) zfs-kernel (†2.1.4-4.9.309) zfs-kernel (†2.1.4-4.9.309)

Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/166111
```
