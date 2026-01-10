From: "aalexei" <aalexei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 10 Jan 2026 08:46:11 +0000
Message-ID: <225743.c3732167722@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3732167722
X-GitHub-Login: aalexei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also got a green-tinted image in qcam. Can't get obs or zoom to see the camera though, `libcamerify zoom` etc, doesn't help. Using the config by joshkraan https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3717229119
```
Lenovo ThinkPad X1 2-in-1 Gen 9

> uname -a
Linux cryptonomicon 6.18.4 #1-NixOS SMP PREEMPT_DYNAMIC Thu Jan  8 09:17:22 UTC 2026 x86_64 GNU/Linux

> nixos-version
26.05.20260108.3497aa5 (Yarara)

> lsmod | grep -Ei "int3472|ipu"
intel_ipu6_psys       122880  0
intel_ipu6_isys       139264  6
videobuf2_dma_sg       28672  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       94208  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
v4l2_fwnode            36864  7 intel_ipu6_isys,ov08x40
intel_skl_int3472_tps68470    24576  0
v4l2_async             32768  3 v4l2_fwnode,intel_ipu6_isys,ov08x40
videodev              405504  13 v4l2_async,v4l2_fwnode,videobuf2_v4l2,intel_ipu6_isys,ov08x40
intel_skl_int3472_discrete    28672  1
mc                     90112  8 v4l2_async,videodev,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common,ov08x40
intel_skl_int3472_common    16384  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
intel_ipu6             90112  8 intel_ipu6_isys,intel_ipu6_psys
led_class              24576  7 snd_hda_codec_generic,videodev,input_leds,wacom,iwlmvm,thinkpad_acpi,intel_skl_int3472_discrete
ipu_bridge             28672  2 intel_ipu6,intel_ipu6_isys

> sudo dmesg | grep -Ei "int3472|ipu"
[    0.004873] ACPI: SSDT 0x000000004E12A000 0000F9 (v02 LENOVO IpuSsdt  00001000 INTL 20210930)
[    2.362431] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    2.379905] intel-ipu6 0000:00:05.0: Found supported sensor OVTI08F4:00
[    2.379972] intel-ipu6 0000:00:05.0: Connected 1 cameras
[    2.383222] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[    2.421420] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[    2.424804] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[    2.427628] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[    2.427791] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
... 
[    2.471443] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[    2.471453] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
[    2.473801] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[    2.475345] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
...
[    2.729485] intel_ipu6_psys: loading out-of-tree module taints kernel.
[    2.745216] intel_ipu6_psys.psys intel_ipu6.psys.40: pkg_dir entry count:8
[    2.745665] intel_ipu6_psys.psys intel_ipu6.psys.40: psys probe minor: 0
[ 3169.804759] intel-ipu6 0000:00:05.0: IPU6 in secure mode

> iasl -tc dsdt.dat

Intel ACPI Component Architecture
ASL+ Optimizing Compiler/Disassembler version 20251212
Copyright (c) 2000 - 2025 Intel Corporation

File appears to be binary: found 154721 non-ASCII characters, disassembling
Binary file appears to be a valid ACPI table, disassembling
Input file dsdt.dat, Length 0x70048 (458824) bytes
ACPI: DSDT 0x0000000000000000 070048 (v02 LENOVO ICL      00000002      01000013)
Pass 1 parse of [DSDT]
Pass 2 parse of [DSDT]
Parsing Deferred Opcodes (Methods/Buffers/Packages/Regions)

Parsing completed
ACPI Warning: NsLookup: Type mismatch on VEDI (RegionField), searching for (Buffer) (20251212/nsaccess-868)
ACPI Warning: NsLookup: Type mismatch on VEDI (RegionField), searching for (Buffer) (20251212/nsaccess-868)
ACPI Warning: NsLookup: Type mismatch on VEDI (RegionField), searching for (Buffer) (20251212/nsaccess-868)
Disassembly completed
ASL Output:    dsdt.dsl - 3416785 bytes

 iASL Warning: There were 52 external control methods found during
 disassembly, but only 564 were resolved (4294966784 unresolved). Additional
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

> grep -A4 '(CAM' dsdt.dsl
            Device (CAM0)
            {
                Name (_HID, "INT3471")  // _HID: Hardware ID
                Name (_CID, "INT3471")  // _CID: Compatible ID
                Name (_DDN, "IMX135-CRDG2")  // _DDN: DOS Device Name
--
            Device (CAM1)
            {
                Name (_HID, "INT3474")  // _HID: Hardware ID
                Name (_CID, "INT3474")  // _CID: Compatible ID
                Name (_DDN, "OV2740-CRDG2")  // _DDN: DOS Device Name
```
