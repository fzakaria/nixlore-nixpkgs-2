From: "fduraffourg" <fduraffourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 21 Mar 2025 10:47:22 +0000
Message-ID: <225743.c2742997072@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2742997072
X-GitHub-Login: fduraffourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure:
- device: Dell Latitude 7350
- `Linux latitudep 6.13.7 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:08:08 UTC 2025 x86_64 GNU/Linux`
- `25.05beta770807.a84ebe20c6bc (Warbler)`
```
% lsmod | grep -Ei "int3472|ipu"
intel_ipu6_psys       118784  0
intel_ipu6_isys       143360  0
videobuf2_dma_sg       24576  2 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       94208  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
intel_skl_int3472_tps68470    20480  0
intel_ipu6             90112  2 intel_ipu6_isys,intel_ipu6_psys
v4l2_fwnode            32768  2 intel_ipu6_isys,ov02e10
ipu_bridge             24576  2 intel_ipu6,intel_ipu6_isys
v4l2_async             32768  3 v4l2_fwnode,intel_ipu6_isys,ov02e10
intel_skl_int3472_discrete    28672  0
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
videodev              401408  7 v4l2_async,v4l2_fwnode,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,ov02e10
mc                     90112  6 v4l2_async,videodev,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common,ov02e10
led_class              24576  6 snd_hda_codec_generic,videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete
```
```
% dmesg | grep -Ei "int3472|ipu"
[    0.006379] ACPI: SSDT 0x0000000051FDD000 0000F9 (v02 INTEL  IpuSsdt  00001000 INTL 20210930)
[    9.560238] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[    9.560263] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[    9.583723] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[    9.583735] int3472-discrete INT3472:0c: GPIO type 0x12 unknown; the sensor may not work
[    9.583821] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[    9.583827] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    9.595092] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[    9.595119] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[    9.600023] int3472-discrete INT3472:0c: GPIO type 0x12 unknown; the sensor may not work
[    9.600055] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    9.605083] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[    9.605106] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[    9.608295] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    9.608389] int3472-discrete INT3472:0c: GPIO type 0x12 unknown; the sensor may not work
[    9.608562] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    9.608606] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[    9.619856] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[    9.619882] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[    9.625754] intel-ipu6 0000:00:05.0: FW version: 20230925
[    9.637100] intel-ipu6 0000:00:05.0: Found supported sensor OVTI02E1:00
[    9.637161] intel-ipu6 0000:00:05.0: Connected 1 cameras
[    9.638533] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[    9.651131] int3472-discrete INT3472:0c: GPIO type 0x12 unknown; the sensor may not work
[    9.651172] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    9.669158] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[    9.669188] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[    9.678948] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[    9.686751] int3472-discrete INT3472:0c: GPIO type 0x12 unknown; the sensor may not work
[    9.686782] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    9.710629] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[    9.710778] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[    9.726789] int3472-discrete INT3472:0c: GPIO type 0x12 unknown; the sensor may not work
[    9.727098] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[    9.730837] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[    9.731094] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[    9.733036] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[    9.733043] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
[    9.733523] int3472-discrete INT3472:0c: GPIO type 0x12 unknown; the sensor may not work
[    9.733657] int3472-discrete INT3472:0c: cannot find GPIO chip INTC10D1:00, deferring
[...] The last two lines keeps repeating
```

```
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
