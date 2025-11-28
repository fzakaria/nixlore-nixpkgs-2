From: "plan5" <plan5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 28 Nov 2025 19:38:57 +0000
Message-ID: <225743.c3590211923@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3590211923
X-GitHub-Login: plan5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting failure on Dell Latitude 7450 (nixos 25.11-beta)

-  Dell Latitude 7450

```
[user@host:~]$ uname -a
Linux host 6.12.59 #1-NixOS SMP PREEMPT_DYNAMIC Mon Nov 24 09:36:08 UTC 2025 x86_64 Toybox
```

```
[user@host:~]$ nixos-version 
25.11beta186.2fecba995209 (Xantusia)
```

```
[user@host ~]$ lsmod |grep -Ei "int3472|ipu"
intel_ipu6_psys       122880  0
intel_ipu6_isys       139264  1
videobuf2_dma_sg       24576  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       98304  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
intel_skl_int3472_tps68470    20480  0
v4l2_fwnode            32768  2 intel_ipu6_isys,ov02e10
v4l2_async             32768  3 v4l2_fwnode,intel_ipu6_isys,ov02e10
intel_skl_int3472_discrete    28672  0
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
intel_ipu6             94208  2 intel_ipu6_isys,intel_ipu6_psys
ipu_bridge             24576  2 intel_ipu6,intel_ipu6_isys
videodev              397312  8 v4l2_async,v4l2_fwnode,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,ov02e10
mc                     90112  6 v4l2_async,videodev,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common,ov02e10
led_class              20480  7 snd_hda_codec_generic,videodev,input_leds,wacom,iwlmvm,dell_laptop,intel_skl_int3472_discrete
```

```
[user@host ~]$ sudo dmesg | grep -Ei "int3472|ipu"
[sudo] Passwort für el1042: 
[    0.006001] ACPI: SSDT 0x0000000051FDA000 0000F9 (v02 INTEL  IpuSsdt  00001000 INTL 20210930)
[   12.087596] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   12.087832] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   12.105471] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.105584] intel-ipu6 0000:00:05.0: FW version: 20230925
[   12.105700] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.107229] intel-ipu6 0000:00:05.0: Found supported sensor OVTI02E1:00
[   12.107291] intel-ipu6 0000:00:05.0: Connected 1 cameras
[   12.109031] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[   12.120639] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.120710] int3472-discrete INT3472:0c: GPIO type 0x12 unknown; the sensor may not work
[   12.120722] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.120755] int3472-discrete INT3472:0c: unknown \_SB.GPI0 pin number mismatch _DSM 17 resource 369
[   12.120758] int3472-discrete INT3472:0c: GPIO type 0x02 unknown; the sensor may not work
[   12.124252] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.124299] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.134526] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.134559] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.142497] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.142577] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.149107] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[   12.158633] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.158744] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.168117] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.168140] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.179064] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.179086] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.182714] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.182738] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.189202] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.189263] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.198784] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[   12.198794] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
[   12.201567] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.201613] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.224360] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.225019] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.239255] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.239286] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.244884] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.244910] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.249462] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.249509] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.261759] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.261787] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.271894] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.271918] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.283472] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.283486] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.307811] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.307889] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.372511] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.372528] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.432094] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.432123] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.477186] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.477218] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.524243] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.524263] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.581099] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.581130] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.616359] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.616404] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.680006] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.680109] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.756697] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.756722] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.834077] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.834109] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.840166] intel_ipu6_psys.psys intel_ipu6.psys.40: pkg_dir entry count:8
[   12.840565] intel_ipu6_psys.psys intel_ipu6.psys.40: psys probe minor: 0
[   12.966154] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.966890] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   12.997686] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   12.997715] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   13.021158] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   13.021196] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   13.045080] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   13.045113] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   13.085127] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   13.085170] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   13.138314] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   13.138360] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   13.480712] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   13.480822] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   13.501855] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   13.501893] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   13.523863] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   13.523898] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   13.532284] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   13.532810] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   14.064660] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   14.064770] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   14.066760] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   14.066788] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   24.177352] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   24.177385] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[   24.177743] platform INT3472:01: deferred probe pending: int3472-discrete: Failed to get GPIO
[   82.887068] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[   82.887103] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
```

```
[nix-shell:~]$ grep -A4 '(CAM' dsdt.dsl 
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
