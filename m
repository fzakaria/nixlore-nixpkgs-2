From: "simisimis" <simisimis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 11 Apr 2023 13:46:24 +0000
Message-ID: <225743.c1503386580@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1503386580
X-GitHub-Login: simisimis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for putting time to hunt this down.

`Dell XPS 13 Plus 9320`

I am unable to get camera to show anything. Chromium/firefox detects a camera as Intel MIPI Camera. Then it just shows black screen. Some seconds later it disappears(on chromium) saying it cannot detect camera even though it first detected and was showing black screen.
```
$ uname -a
Linux hostname 6.1.23 #1-NixOS SMP PREEMPT_DYNAMIC Thu Apr  6 10:10:58 UTC 2023 x86_64 GNU/Linux
```
```
$ nixos-version
23.05.20230409.fd531de (Stoat)
```
```
$lsmod | grep -Ei "int3472|ipu"
intel_ipu6_isys       139264  0
videobuf2_dma_contig    20480  1 intel_ipu6_isys
videobuf2_v4l2         36864  1 intel_ipu6_isys
videobuf2_common       69632  4 videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,videobuf2_memops
v4l2_fwnode            32768  3 ov01a10,intel_ipu6_isys,ov2740
v4l2_async             28672  4 v4l2_fwnode,ov01a10,intel_ipu6_isys,ov2740
intel_ipu6_psys        98304  0
videodev              282624  8 v4l2_async,videobuf2_v4l2,ov01a10,v4l2loopback,intel_ipu6_isys,videobuf2_common,ov2740
intel_skl_int3472_tps68470    20480  0
intel_ipu6            102400  2 intel_ipu6_isys,intel_ipu6_psys
mfd_core               20480  5 intel_pmc_bxt,ljca,intel_skl_int3472_tps68470,hid_sensor_hub,intel_lpss
regmap_i2c             16384  2 intel_skl_int3472_tps68470,ov2740
mc                     73728  8 v4l2_async,videodev,snd_usb_audio,videobuf2_v4l2,ov01a10,intel_ipu6_isys,videobuf2_common,ov2740
intel_skl_int3472_discrete    16384  0
i2c_core              114688  21 v4l2_async,i2c_designware_platform,videodev,i2c_hid,i2c_designware_core,drm_kms_helper,intel_hid,intel_ipu6,i2c_algo_bit,intel_skl_int3472_tps68470,ov01a10,drm_display_helper,i2c_smbus,i2c_ljca,i2c_i801,i2c_hid_acpi,i915,psmouse,regmap_i2c,ov2740,drm
```
```
$ dmesg | grep -Ei "int3472|ipu"
[    0.007737] ACPI: SSDT 0x000000005D765000 000150 (v02 INTEL  IpuSsdt  00001000 INTL 20200717)
[   22.379609] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[   22.387809] int3472-discrete INT3472:06: GPIO type 0x02 unknown; the sensor may not work
[   22.471462] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   22.471608] intel-ipu6 0000:00:05.0: Device 0x465d (rev: 0x2)
[   22.471626] intel-ipu6 0000:00:05.0: physical base address 0x603c000000
[   22.471628] intel-ipu6 0000:00:05.0: mapped as: 0x0000000069b56ce2
[   22.471692] intel-ipu6 0000:00:05.0: Unable to set secure mode
[   22.471693] intel-ipu6 0000:00:05.0: IPU in non-secure mode
[   22.471695] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   22.471696] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[   22.471882] intel-ipu6 0000:00:05.0: Skip ipc reset for non-secure mode
[   22.471886] intel-ipu6 0000:00:05.0: IPC reset done
[   22.471887] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   22.496663] intel-ipu6 0000:00:05.0: FW version: 20220510
[   22.497853] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[   22.575533] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[   22.575654] intel-ipu6-psys intel-ipu6-psys0: psys probe minor:
```
```
$ iasl -tc dsdt.dat

Intel ACPI Component Architecture
ASL+ Optimizing Compiler/Disassembler version 20221020
Copyright (c) 2000 - 2022 Intel Corporation

File appears to be binary: found 159917 non-ASCII characters, disassembling
Binary file appears to be a valid ACPI table, disassembling
Input file dsdt.dat, Length 0x71464 (463972) bytes
ACPI: DSDT 0x0000000000000000 071464 (v02 DELL   Dell Inc 00000002      01000013)
Pass 1 parse of [DSDT]
Pass 2 parse of [DSDT]
Parsing Deferred Opcodes (Methods/Buffers/Packages/Regions)

Parsing completed
Disassembly completed
ASL Output:    dsdt.dsl - 3301238 bytes

 iASL Warning: There were 243 external control methods found during
 disassembly, but only 499 were resolved (4294967040 unresolved). Additional
 ACPI tables may be required to properly disassemble the code. This
 resulting disassembler output file may not compile because the
 disassembler did not know how many arguments to assign to the
 unresolved methods. Note: SSDTs can be dynamically loaded at
 runtime and may or may not be available via the host OS.

 To specify the tables needed to resolve external control method
 references, the -e option can be used to specify the filenames.
 Example iASL invocations:
     iasl -e ssdt1.aml ssdt2.aml ssdt3.aml -d dsdt.aml
     iasl -e dsdt.aml ssdt2.aml -d ssdt1.aml
     iasl -e ssdt*.aml -d dsdt.aml

 In addition, the -fe option can be used to specify a file containing
 control method external declarations with the associated method
 argument counts. Each line of the file must be of the form:
     External (<method pathname>, MethodObj, <argument count>)
 Invocation:
     iasl -fe refs.txt -d dsdt.aml
```
```
$ grep -A4 '(CAM' dsdt.dsl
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
