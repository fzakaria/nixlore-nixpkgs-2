From: "mindtheegab" <mindtheegab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 27 Jun 2023 14:48:39 +0000
Message-ID: <225743.c1609660362@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1609660362
X-GitHub-Login: mindtheegab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

device XPS9315 not working at all

```Linux nixos 6.1.35 #1-NixOS SMP PREEMPT_DYNAMIC Wed Jun 21 14:01:03 UTC 2023 x86_64 GNU/Linux```

```$ nixos-version
23.05.1353.35130d4b4f0 (Stoat)
```

```
 lsmod | grep -Ei "int3472|ipu"
intel_ipu6_isys       139264  0
videobuf2_dma_contig    20480  1 intel_ipu6_isys
videobuf2_v4l2         36864  1 intel_ipu6_isys
videobuf2_common       69632  4 videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,videobuf2_memops
intel_ipu6_psys        98304  0
intel_ipu6            102400  2 intel_ipu6_isys,intel_ipu6_psys
intel_skl_int3472_tps68470    20480  0
v4l2_fwnode            32768  2 ov01a10,intel_ipu6_isys
mfd_core               20480  5 intel_pmc_bxt,ljca,intel_skl_int3472_tps68470,hid_sensor_hub,intel_lpss
regmap_i2c             16384  1 intel_skl_int3472_tps68470
v4l2_async             28672  3 v4l2_fwnode,ov01a10,intel_ipu6_isys
intel_skl_int3472_discrete    16384  0
videodev              282624  7 v4l2_async,videobuf2_v4l2,ov01a10,v4l2loopback,intel_ipu6_isys,videobuf2_common
mc                     73728  6 v4l2_async,videodev,videobuf2_v4l2,ov01a10,intel_ipu6_isys,videobuf2_common
i2c_core              114688  20 v4l2_async,i2c_designware_platform,videodev,i2c_hid,i2c_designware_core,drm_kms_helper,intel_hid,intel_ipu6,i2c_algo_bit,intel_skl_int3472_tps68470,ov01a10,drm_display_helper,i2c_smbus,i2c_ljca,i2c_i801,i2c_hid_acpi,i915,psmouse,regmap_i2c,drm
```
```
$ dmesg | grep -Ei "int3472|ipu"
[    0.005634] ACPI: SSDT 0x000000005D75F000 000150 (v02 INTEL  IpuSsdt  00001000 INTL 20200717)
[   22.410008] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[   22.413868] int3472-discrete INT3472:06: GPIO type 0x02 unknown; the sensor may not work
[   22.521780] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   22.521914] intel-ipu6 0000:00:05.0: Device 0x465d (rev: 0x6)
[   22.521930] intel-ipu6 0000:00:05.0: physical base address 0x6078000000
[   22.521931] intel-ipu6 0000:00:05.0: mapped as: 0x0000000078583f27
[   22.524027] intel-ipu6 0000:00:05.0: Unable to set secure mode
[   22.524030] intel-ipu6 0000:00:05.0: IPU in non-secure mode
[   22.524032] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   22.524034] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   22.524179] intel-ipu6 0000:00:05.0: Skip ipc reset for non-secure mode
[   22.524181] intel-ipu6 0000:00:05.0: IPC reset done
[   22.524182] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   22.545340] intel-ipu6 0000:00:05.0: FW version: 20220510
[   22.549381] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[   22.675842] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[   22.678032] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
```
```
$   grep -A4 '(CAM' dsdt.dsl 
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
