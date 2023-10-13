From: "struan-robertson" <struan-robertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 13 Oct 2023 17:04:31 +0000
Message-ID: <225743.c1761832155@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1761832155
X-GitHub-Login: struan-robertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently broken for me on a Dell XPS 13 Plus (9320).
Can select Intel MIPI camera in firefox but has a black screen.

- `uname -a`

```
Linux nixlaptop 6.5.6 #1-NixOS SMP PREEMPT_DYNAMIC Fri Oct  6 11:16:31 UTC 2023 x86_64 GNU/Linux
```
- `nixos-version`

```
23.05.20231011.bd1cde4 (Stoat)
```
- ` lsmod | grep -Ei "int3472|ipu"`

```
intel_ipu6_isys       155648  0
videobuf2_dma_contig    24576  1 intel_ipu6_isys
videobuf2_v4l2         36864  1 intel_ipu6_isys
videobuf2_common       77824  4 videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,videobuf2_memops
intel_ipu6_psys       110592  0
intel_ipu6            118784  2 intel_ipu6_isys,intel_ipu6_psys
intel_skl_int3472_tps68470    20480  0
mfd_core               12288  5 intel_pmc_bxt,ljca,intel_skl_int3472_tps68470,hid_sensor_hub,intel_lpss
regmap_i2c             12288  1 intel_skl_int3472_tps68470
v4l2_fwnode            32768  2 ov01a10,intel_ipu6_isys
v4l2_async             28672  3 v4l2_fwnode,ov01a10,intel_ipu6_isys
intel_skl_int3472_discrete    28672  0
videodev              356352  10 v4l2_async,v4l2_fwnode,videobuf2_v4l2,ov01a10,v4l2loopback,intel_ipu6_isys
mc                     90112  6 v4l2_async,videodev,videobuf2_v4l2,ov01a10,intel_ipu6_isys,videobuf2_common
i2c_core              135168  20 v4l2_async,i2c_designware_platform,videodev,i2c_hid,i2c_designware_core,drm_kms_helper,intel_hid,intel_ipu6,i2c_algo_bit,intel_skl_int3472_tps68470,ov01a10,drm_display_helper,i2c_smbus,i2c_ljca,i2c_i801,i2c_hid_acpi,i915,psmouse,regmap_i2c,drm
led_class              20480  5 videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete
```
- ` dmesg | grep -Ei "int3472|ipu"`

```
[    0.006253] ACPI: SSDT 0x000000005DB59000 000150 (v02 INTEL  IpuSsdt  00001000 INTL 20200717)
[   13.357695] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[   13.367961] int3472-discrete INT3472:06: GPIO type 0x02 unknown; the sensor may not work
[   13.412578] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   13.412695] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[   13.412705] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   13.412706] intel-ipu6 0000:00:05.0: mapped as: 0x00000000e706baa6
[   13.412789] intel-ipu6 0000:00:05.0: Unable to set secure mode
[   13.412791] intel-ipu6 0000:00:05.0: IPU in non-secure mode
[   13.412792] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   13.412794] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   13.412804] intel-ipu6 0000:00:05.0: Skip ipc reset for non-secure mode
[   13.412805] intel-ipu6 0000:00:05.0: IPC reset done
[   13.412806] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   13.413437] intel-ipu6 0000:00:05.0: Direct firmware load for intel/ipu6ep_fw.bin failed with error -2
[   13.413442] intel-ipu6 0000:00:05.0: Requesting signed firmware failed
[   13.414719] intel-ipu6: probe of 0000:00:05.0 failed with error -2
```

- `grep -A4 '(CAM' dsdt.dsl`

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
