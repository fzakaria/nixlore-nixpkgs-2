From: "truatpasteurdotfr" <truatpasteurdotfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sun, 03 Dec 2023 14:56:03 +0000
Message-ID: <225743.c1837507719@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1837507719
X-GitHub-Login: truatpasteurdotfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Reporting Failure

- Device: `Dell Precision 5480 with A2000 gpu`
- uname -a
`Linux nixos 6.1.64 #1-NixOS SMP PREEMPT_DYNAMIC Tue Nov 28 17:07:23 UTC 2023 x86_64 GNU/Linux`
- nixos-version
`23.11.1115.5de0b32be6e8 (Tapir)`
- lsmod | grep -Ei "int3472|ipu"
```
intel_skl_int3472_tps68470    20480  0 
intel_skl_int3472_discrete    16384  0 
```
- dmesg | grep -Ei "int3472|ipu"
``` 
[    0.004674] ACPI: SSDT 0x000000004D74E000 000150 (v02 INTEL  IpuSsdt  00001000 INTL 20200717) 
[    2.681390] int3472-discrete INT3472:01: INT3472 seems to have no dependents. 
[    2.688940] int3472-discrete INT3472:06: No sensor module config 
[    2.689390] int3472-discrete INT3472:06: error -EINVAL: Failed to map regulator to sensor 
[    2.690683] int3472-discrete: probe of INT3472:06 failed with error -22 
```
- iasl -tc dsdt.dat
```
 
Intel ACPI Component Architecture 
ASL+ Optimizing Compiler/Disassembler version 20230628 
Copyright (c) 2000 - 2023 Intel Corporation 

File appears to be binary: found 192838 non-ASCII characters, disassembling 
Binary file appears to be a valid ACPI table, disassembling 
Input file dsdt.dat, Length 0x86E07 (552455) bytes 
ACPI: DSDT 0x0000000000000000 086E07 (v02 DELL   Dell Inc 00000002      01000013) 
Pass 1 parse of [DSDT] 
Pass 2 parse of [DSDT] 
Parsing Deferred Opcodes (Methods/Buffers/Packages/Regions) 

Parsing completed 
Disassembly completed 
ASL Output:    dsdt.dsl - 3983142 bytes 

 iASL Warning: There were 251 external control methods found during 
 disassembly, but only 507 were resolved (4294967040 unresolved). Additional 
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
- grep -A4 '(CAM' dsdt.dsl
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
