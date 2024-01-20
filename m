From: "samyak-jain" <samyak-jain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 20 Jan 2024 17:10:05 +0000
Message-ID: <225743.c1902178015@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1902178015
X-GitHub-Login: samyak-jain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated to the latest unstable and still face this issue

# Reporting Failure

- Device: `HP Spectre x360 2-in-1 Laptop 14-ef2xxx`
- `uname -a`
```
Linux nixos 6.6.12 #1-NixOS SMP PREEMPT_DYNAMIC Mon Jan 15 17:57:06 UTC 2024 x86_64 GNU/Linux
```
- `nixos-version`
```
24.05.20240117.842d9d8 (Uakari)
```
- `lsmod | grep -Ei "int3472|ipu"`
```
intel_ipu6_isys       151552  0
videobuf2_dma_contig    24576  1 intel_ipu6_isys
videobuf2_v4l2         36864  1 intel_ipu6_isys
videobuf2_common       77824  4 videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,videobuf2_memops
intel_ipu6_psys       110592  0
intel_ipu6            122880  2 intel_ipu6_isys,intel_ipu6_psys
intel_skl_int3472_tps68470    20480  0
v4l2_fwnode            32768  2 hi556,intel_ipu6_isys
v4l2_async             32768  3 v4l2_fwnode,hi556,intel_ipu6_isys
intel_skl_int3472_discrete    28672  2
videodev              352256  8 v4l2_async,v4l2_fwnode,hi556,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,ProCapture
mc                     90112  6 v4l2_async,videodev,hi556,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common
led_class              20480  6 snd_hda_codec_generic,videodev,input_leds,iwlmvm,hid_apple,intel_skl_int3472_discrete
firmware_class         53248  16 btrtl,snd_hda_intel,intel_ipu6,xhci_pci_renesas,btmtk,snd_sof,drm_display_helper,intel_ipu6_isys,btintel,btbcm,iwlwifi,btusb,i915,intel_ipu6_psys,cfg80211,drm
```
- `dmesg | grep -Ei "int3472|ipu"`
```
[    8.385054] int3472-discrete INT3472:01: reset \_SB.GPI0 pin number mismatch _DSM 141 resource 301
[    8.385138] int3472-discrete INT3472:01: power-enable \_SB.GPI0 pin number mismatch _DSM 142 resource 302
[    8.394730] int3472-discrete INT3472:02: reset \_SB.GPI0 pin number mismatch _DSM 144 resource 304
[    8.394813] int3472-discrete INT3472:02: power-enable \_SB.GPI0 pin number mismatch _DSM 140 resource 300
[    8.396580] int3472-discrete INT3472:01: reset \_SB.GPI0 pin number mismatch _DSM 141 resource 301
[    8.396666] int3472-discrete INT3472:01: power-enable \_SB.GPI0 pin number mismatch _DSM 142 resource 302
[    8.400105] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[    8.483640] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    8.483786] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[    8.483802] intel-ipu6 0000:00:05.0: physical base address 0x601c000000
[    8.483803] intel-ipu6 0000:00:05.0: mapped as: 0x00000000205ddfc2
[    8.483854] intel-ipu6 0000:00:05.0: IPU in secure mode
[    8.483855] intel-ipu6 0000:00:05.0: IPU secure touch = 0x80000000
[    8.483855] intel-ipu6 0000:00:05.0: IPU camera mask = 0x0
[    8.485184] intel-ipu6 0000:00:05.0: IPC reset done
[    8.485190] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    8.503469] intel-ipu6 0000:00:05.0: FW version: 20230102
[    8.506094] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[    8.506116] intel-ipu6 0000:00:05.0: physical base address 0x601c000000
[    8.506117] intel-ipu6 0000:00:05.0: mapped as: 0x00000000af469d58
[    8.506158] intel-ipu6 0000:00:05.0: IPU in secure mode
[    8.506160] intel-ipu6 0000:00:05.0: IPU secure touch = 0x80000000
[    8.506161] intel-ipu6 0000:00:05.0: IPU camera mask = 0x0
[    8.508008] intel-ipu6 0000:00:05.0: IPC reset done
[    8.508010] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    8.522455] intel-ipu6 0000:00:05.0: FW version: 20230102
[    8.523408] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[    8.523430] intel-ipu6 0000:00:05.0: physical base address 0x601c000000
[    8.523432] intel-ipu6 0000:00:05.0: mapped as: 0x00000000205ddfc2
[    8.523487] intel-ipu6 0000:00:05.0: IPU in secure mode
[    8.523489] intel-ipu6 0000:00:05.0: IPU secure touch = 0x80000000
[    8.523490] intel-ipu6 0000:00:05.0: IPU camera mask = 0x0
[    8.525606] intel-ipu6 0000:00:05.0: IPC reset done
[    8.525610] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    8.543038] intel-ipu6 0000:00:05.0: FW version: 20230102
[    8.544654] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[    8.544665] intel-ipu6 0000:00:05.0: physical base address 0x601c000000
[    8.544667] intel-ipu6 0000:00:05.0: mapped as: 0x00000000af469d58
[    8.544753] intel-ipu6 0000:00:05.0: IPU in secure mode
[    8.544754] intel-ipu6 0000:00:05.0: IPU secure touch = 0x80000000
[    8.544755] intel-ipu6 0000:00:05.0: IPU camera mask = 0x0
[    8.546792] intel-ipu6 0000:00:05.0: IPC reset done
[    8.546795] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    8.559555] intel-ipu6 0000:00:05.0: FW version: 20230102
[    8.560009] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[    8.560019] intel-ipu6 0000:00:05.0: physical base address 0x601c000000
[    8.560019] intel-ipu6 0000:00:05.0: mapped as: 0x00000000640da9dc
[    8.560051] intel-ipu6 0000:00:05.0: IPU in secure mode
[    8.560052] intel-ipu6 0000:00:05.0: IPU secure touch = 0x80000000
[    8.560053] intel-ipu6 0000:00:05.0: IPU camera mask = 0x0
[    8.561874] intel-ipu6 0000:00:05.0: IPC reset done
[    8.561876] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    8.577973] intel-ipu6 0000:00:05.0: FW version: 20230102
[    8.578495] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x1)
[    8.578509] intel-ipu6 0000:00:05.0: physical base address 0x601c000000
[    8.578511] intel-ipu6 0000:00:05.0: mapped as: 0x00000000205ddfc2
[    8.578606] intel-ipu6 0000:00:05.0: IPU in secure mode
[    8.578607] intel-ipu6 0000:00:05.0: IPU secure touch = 0x80000000
[    8.578608] intel-ipu6 0000:00:05.0: IPU camera mask = 0x0
[    8.580411] intel-ipu6 0000:00:05.0: IPC reset done
[    8.580412] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    8.596015] intel-ipu6 0000:00:05.0: FW version: 20230102
[    8.596726] intel-ipu6 0000:00:05.0: Found supported sensor INT3537:00
[    8.596800] intel-ipu6 0000:00:05.0: Connected 1 cameras
[    8.597678] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[    8.609360] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[    8.679814] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[    8.679830] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[    8.679958] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[    8.680038] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
[    8.792427] intel-ipu6-isys intel-ipu6-isys0: bind hi556 19-0020 nlanes is 2 port is 3
[    8.792805] intel-ipu6-isys intel-ipu6-isys0: All sensor registration completed.
[    9.840992] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[    9.844027] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   10.869272] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   10.869297] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   11.894947] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   11.894976] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   12.924878] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   12.924907] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   13.953167] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   13.953197] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   14.981334] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   14.981362] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   16.006760] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   16.006788] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
```
- ```
     nix shell nixpkgs#acpica-tools
     sudo cat /sys/firmware/acpi/tables/DSDT > dsdt.dat
     iasl -tc dsdt.dat
     grep -A4 '(CAM' dsdt.dsl # output of this please
```
        Device (CAM0)
        {
            Name (_HID, "INT3471")  // _HID: Hardware ID
            Name (_DDN, "IMX135-CRDG2")  // _DDN: DOS Device Name
            Name (_UID, "0")  // _UID: Unique ID
--
        Device (CAM1)
        {
            Name (_HID, "INT3474")  // _HID: Hardware ID
            Name (_DDN, "OV2740-CRDG2")  // _DDN: DOS Device Name
            Name (_UID, "0")  // _UID: Unique ID
```
