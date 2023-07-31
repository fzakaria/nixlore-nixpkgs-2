From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 31 Jul 2023 11:17:34 +0000
Message-ID: <225743.c1658172363@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1658172363
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed the drivers by enabling the module with
```
hardware.ipu6 = {
    enable = true;
    platform = "ipu6ep";
};
```
According to the description, `ipu6ep` should be the right one for my device, as the CPU in this Dell Latitude 7440 is an 13th Gen Intel® Core™ i7-1370P. The video devices show up but I am getting a black static frame in all applications I tested. I also tried `ipu6` platform, but that did not help.

## Reporting failure

- Device
Dell Latitude 7440

- `uname -a`
```
Linux <hostname> 6.4.6 #1-NixOS SMP PREEMPT_DYNAMIC Mon Jul 24 16:56:41 UTC 2023 x86_64 GNU/Linux
```
- NixOS Version
23.11 (unstable)

- `lsmod | grep -Ei "int3472|ipu"`
```
intel_ipu6_isys       155648  0
videobuf2_dma_contig    24576  1 intel_ipu6_isys
videobuf2_v4l2         32768  1 intel_ipu6_isys
videobuf2_common       73728  4 videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,videobuf2_memops
intel_ipu6_psys       110592  0
intel_ipu6            114688  2 intel_ipu6_isys,intel_ipu6_psys
intel_skl_int3472_tps68470    20480  0
v4l2_fwnode            32768  2 ov02c10,intel_ipu6_isys
v4l2_async             28672  3 v4l2_fwnode,ov02c10,intel_ipu6_isys
intel_skl_int3472_discrete    24576  0
videodev              339968  8 v4l2_async,v4l2_fwnode,videobuf2_v4l2,ov02c10,v4l2loopback,intel_ipu6_isys
mc                     81920  6 v4l2_async,videodev,videobuf2_v4l2,ov02c10,intel_ipu6_isys,videobuf2_common
led_class              20480  6 snd_hda_codec_generic,videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete
firmware_class         49152  18 btrtl,snd_hda_intel,intel_ipu6,xhci_pci_renesas,btmtk,snd_sof,drm_display_helper,mei_vsc,intel_ipu6_isys,btintel,btbcm,iwlwifi,btusb,i915,r8152,intel_ipu6_psys,cfg80211,drm
```
-  `dmesg | grep -Ei "int3472|ipu"`
```
[    0.004125] ACPI: SSDT 0x000000005B740000 000150 (v02 INTEL  IpuSsdt  00001000 INTL 20200717)
[    8.655388] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[    8.662753] int3472-discrete INT3472:06: No sensor module config
[    8.663321] int3472-discrete INT3472:06: error -EINVAL: Failed to map regulator to sensor
[    8.664604] int3472-discrete: probe of INT3472:06 failed with error -22
[    8.732502] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    8.732630] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[    8.732645] intel-ipu6 0000:00:05.0: physical base address 0x6054000000
[    8.732647] intel-ipu6 0000:00:05.0: mapped as: 0x00000000f98c7a25
[    8.732716] intel-ipu6 0000:00:05.0: IPU in secure mode
[    8.732719] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    8.732721] intel-ipu6 0000:00:05.0: IPU camera mask = 0x0
[    8.734539] intel-ipu6 0000:00:05.0: IPC reset done
[    8.734541] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    8.748102] intel-ipu6 0000:00:05.0: FW version: 20220510
[    8.753289] intel-ipu6 0000:00:05.0: Found supported sensor OVTI02C1:00
[    8.753672] intel-ipu6 0000:00:05.0: Connected 1 cameras
[    8.754931] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[    8.764953] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[    8.837968] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[    8.838075] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[    9.001525] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[    9.001678] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
[   10.804526] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   10.804534] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
[   12.808061] intel-ipu6-isys intel-ipu6-isys0: Device release time out -16
[   12.843988] intel-ipu6-isys intel-ipu6-isys0: Clearing old context
[  796.198074] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[  796.198076] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[  796.198078] intel-ipu6-isys intel-ipu6-isys0: pipeline start failed
[  846.443654] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[  846.443660] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[  846.443665] intel-ipu6-isys intel-ipu6-isys0: pipeline start failed
```
- `grep -A4 '(CAM' /tmp/dsdt.dsl`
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
My colleague was able to get his webcam working (at least in the browser) on the same model on Arch Linux by following [these instructions](https://github.com/stefanpartheym/archlinux-ipu6-webcam) .
