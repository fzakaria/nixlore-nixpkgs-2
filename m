From: "avandecreme" <avandecreme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 09 Jun 2023 07:37:45 +0000
Message-ID: <225743.c1584115468@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1584115468
X-GitHub-Login: avandecreme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not working on my Dell XPS 9315.

Since I am not certain it is the correct thing to do, here is the only thing that I added to my config:
```nix
  hardware.ipu6 = {
    enable = true;
    platform = "ipu6ep";
  };
```

`uname -a`  
`Linux hostname 6.3.5 #1-NixOS SMP PREEMPT_DYNAMIC Tue May 30 13:17:29 UTC 2023 x86_64 GNU/Linux`


`nixos-version`  
`23.05.20230605.70f7275 (Stoat)`


`lsmod | grep -Ei "int3472|ipu"`
```
intel_ipu6_isys       159744  0
videobuf2_dma_contig    24576  1 intel_ipu6_isys
videobuf2_v4l2         36864  1 intel_ipu6_isys
videobuf2_common       73728  4 videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,videobuf2_memops
intel_ipu6_psys       110592  0
intel_skl_int3472_tps68470    20480  0
intel_ipu6            118784  2 intel_ipu6_isys,intel_ipu6_psys
regmap_i2c             16384  1 intel_skl_int3472_tps68470
mfd_core               20480  5 intel_pmc_bxt,ljca,intel_skl_int3472_tps68470,hid_sensor_hub,intel_lpss
v4l2_fwnode            32768  2 ov01a10,intel_ipu6_isys
v4l2_async             32768  3 v4l2_fwnode,ov01a10,intel_ipu6_isys
intel_skl_int3472_discrete    28672  0
videodev              344064  7 v4l2_async,v4l2_fwnode,videobuf2_v4l2,ov01a10,v4l2loopback,intel_ipu6_isys
mc                     86016  6 v4l2_async,videodev,videobuf2_v4l2,ov01a10,intel_ipu6_isys,videobuf2_common
i2c_core              135168  20 v4l2_async,i2c_designware_platform,videodev,i2c_hid,i2c_designware_core,drm_kms_helper,intel_hid,intel_ipu6,i2c_algo_bit,intel_skl_int3472_tps68470,ov01a10,drm_display_helper,i2c_smbus,i2c_ljca,i2c_i801,i2c_hid_acpi,i915,psmouse,regmap_i2c,drm
led_class              24576  5 videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete
```

`dmesg | grep -Ei "int3472|ipu"`
```
[    0.004423] ACPI: SSDT 0x000000005D75F000 000150 (v02 INTEL  IpuSsdt  00001000 INTL 20200717)
[   11.311850] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[   11.348969] int3472-discrete INT3472:06: GPIO type 0x02 unknown; the sensor may not work
[   11.382099] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   11.382274] intel-ipu6 0000:00:05.0: Device 0x465d (rev: 0x6)
[   11.382285] intel-ipu6 0000:00:05.0: physical base address 0x6076000000
[   11.382286] intel-ipu6 0000:00:05.0: mapped as: 0x0000000010d4cfe3
[   11.382353] intel-ipu6 0000:00:05.0: Unable to set secure mode
[   11.382355] intel-ipu6 0000:00:05.0: IPU in non-secure mode
[   11.382356] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   11.382358] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   11.382362] intel-ipu6 0000:00:05.0: Skip ipc reset for non-secure mode
[   11.382363] intel-ipu6 0000:00:05.0: IPC reset done
[   11.382363] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   11.399600] intel-ipu6 0000:00:05.0: FW version: 20220510
[   11.400850] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[   11.491268] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[   11.491456] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
```

`acpica-tools`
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
