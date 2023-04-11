From: "Garionion" <Garionion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 11 Apr 2023 16:15:41 +0000
Message-ID: <225743.c1503698367@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1503698367
X-GitHub-Login: Garionion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also Dell XPS 13 Plus (9320):
Does also not work at all

`Linux dellxps13plus 6.2.10 #1-NixOS SMP PREEMPT_DYNAMIC Thu Apr  6 10:12:48 UTC 2023 x86_64 GNU/Linux`
nixos-version: `23.05pre472020.db24d86dd8a (Stoat)`

lsmod | grep -Ei "int3472|ipu":
```
❯ lsmod | grep -Ei "int3472|ipu"
intel_ipu6_isys       159744  0
videobuf2_dma_contig    24576  1 intel_ipu6_isys
videobuf2_v4l2         36864  2 intel_ipu6_isys,uvcvideo
videobuf2_common       73728  6 videobuf2_vmalloc,videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,uvcvideo,videobuf2_memops
intel_ipu6_psys       110592  0
intel_skl_int3472_tps68470    20480  0
intel_ipu6            118784  2 intel_ipu6_isys,intel_ipu6_psys
regmap_i2c             16384  1 intel_skl_int3472_tps68470
v4l2_fwnode            32768  2 ov01a10,intel_ipu6_isys
mfd_core               20480  5 intel_pmc_bxt,ljca,intel_skl_int3472_tps68470,hid_sensor_hub,intel_lpss
v4l2_async             32768  3 v4l2_fwnode,ov01a10,intel_ipu6_isys
intel_skl_int3472_discrete    16384  0
videodev              315392  9 v4l2_async,videobuf2_v4l2,ov01a10,v4l2loopback,intel_ipu6_isys,uvcvideo
mc                     81920  10 v4l2_async,videodev,snd_usb_audio,videobuf2_v4l2,ov01a10,intel_ipu6_isys,uvcvideo,videobuf2_common
i2c_core              131072  21 v4l2_async,i2c_designware_platform,videodev,i2c_hid,i2c_designware_core,drm_kms_helper,intel_hid,intel_ipu6,i2c_algo_bit,intel_skl_int3472_tps68470,ov01a10,drm_display_helper,i2c_smbus,i2c_ljca,i2c_i801,i2c_hid_acpi,i915,psmouse,regmap_i2c,i2c_dev,drm
```

dmesg | grep -Ei "int3472|ipu":
```
❯ dmesg | grep -Ei "int3472|ipu"
[    0.006630] ACPI: SSDT 0x000000005D765000 000150 (v02 INTEL  IpuSsdt  00001000 INTL 20200717)
[    2.806413] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[    2.812330] int3472-discrete INT3472:06: GPIO type 0x02 unknown; the sensor may not work
[    2.874326] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    2.874426] intel-ipu6 0000:00:05.0: Device 0x465d (rev: 0x2)
[    2.874434] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[    2.874435] intel-ipu6 0000:00:05.0: mapped as: 0x0000000063fe5490
[    2.874498] intel-ipu6 0000:00:05.0: Unable to set secure mode
[    2.874499] intel-ipu6 0000:00:05.0: IPU in non-secure mode
[    2.874499] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    2.874500] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    2.874504] intel-ipu6 0000:00:05.0: Skip ipc reset for non-secure mode
[    2.874505] intel-ipu6 0000:00:05.0: IPC reset done
[    2.874506] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    2.889683] intel-ipu6 0000:00:05.0: FW version: 20220510
[    2.893385] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[    3.028981] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[    3.029461] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
```

output from acpi table:
```
❯  grep -A4 '(CAM' dsdt.dsl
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
