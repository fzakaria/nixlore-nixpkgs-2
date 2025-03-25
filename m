From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 25 Mar 2025 12:47:13 +0000
Message-ID: <225743.c2751146730@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2751146730
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure:

- Lenovo ThinkPad X1 Carbon Gen 12
- `Linux ravel 6.13.7 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:08:08 UTC 2025 x86_64 GNU/Linux`
- `24.11.20250319.b75693f (Vicuna)`

`lsmod | grep -Ei "int3472|ipu"`
```
intel_ipu6_psys       118784  0
intel_ipu6_isys       143360  0
videobuf2_dma_sg       24576  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       94208  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
intel_ipu6             90112  2 intel_ipu6_isys,intel_ipu6_psys
ipu_bridge             24576  2 intel_ipu6,intel_ipu6_isys
intel_skl_int3472_tps68470    20480  0
v4l2_fwnode            32768  2 intel_ipu6_isys,ov08x40
v4l2_async             32768  3 v4l2_fwnode,intel_ipu6_isys,ov08x40
intel_skl_int3472_discrete    28672  0
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
videodev              401408  7 v4l2_async,v4l2_fwnode,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,ov08x40
mc                     90112  7 v4l2_async,videodev,snd_usb_audio,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common,ov08x40
led_class              24576  7 snd_hda_codec_generic,videodev,input_leds,libphy,iwlmvm,thinkpad_acpi,intel_skl_int3472_discrete
```
`dmesg | grep -Ei "int3472|ipu"`
```
[    0.004753] ACPI: SSDT 0x000000004E12A000 0000F9 (v02 LENOVO IpuSsdt  00001000 INTL 20210930)
[   24.627695] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   24.627714] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   24.645728] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
(those three lines repeating)
[   24.770746] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   24.771551] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[   24.777627] intel-ipu6 0000:00:05.0: FW version: 20230925
[   24.782401] intel-ipu6 0000:00:05.0: Found supported sensor OVTI08F4:00
[   24.782444] intel-ipu6 0000:00:05.0: Connected 1 cameras
[   24.783297] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   24.784117] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[   24.784900] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   24.804233] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   24.809310] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   24.809916] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   24.820179] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[   24.825954] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   24.848924] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   24.850886] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   24.865230] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   24.867417] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[   24.867428] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
[   24.876998] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   24.878347] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   24.894986] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   24.898024] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   24.899192] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   24.905495] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   24.985531] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   24.986735] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[   25.159628] intel_ipu6_psys.psys intel_ipu6.psys.40: pkg_dir entry count:8
[   25.159673] intel_ipu6_psys.psys intel_ipu6.psys.40: psys probe minor: 0
[   25.300385] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[   25.302809] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[   25.303161] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
(those three lines repeating)
[ 8668.511693] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[ 8669.035056] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[ 8669.037938] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[ 8669.038039] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[ 8669.039404] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[ 8669.040349] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[ 8669.040362] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[10345.289762] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[10345.671630] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[10345.674569] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[10345.674943] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[10345.676812] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[10345.677468] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[10345.677490] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[10552.314481] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[10552.688826] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[10552.694455] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[10552.694483] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[10552.696176] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[10552.697433] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[10552.697449] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[10787.434363] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[10787.811164] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[10787.814269] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[10787.814293] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[10787.816229] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[10787.817431] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[10787.817462] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[13801.288686] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[13801.667263] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[13801.669651] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[13801.671968] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[13801.673382] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[13801.673925] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[13801.673938] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[71466.469435] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[71466.850972] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[71466.853901] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[71466.854019] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[71466.855443] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[71466.856217] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[71466.856241] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
[74483.993366] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[74484.368546] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[74484.371323] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[74484.371362] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
(those three lines repeating)
[94211.646557] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[94212.019277] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[94212.027226] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[94212.027265] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
(those three lines repeating)
[94892.580745] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[94893.026393] int3472-discrete INT3472:0c: cannot find GPIO chip INTC1007:00, deferring
[94893.030858] int3472-discrete INT3472:0b: GPIO type 0x12 unknown; the sensor may not work
[94893.030956] int3472-discrete INT3472:0b: cannot find GPIO chip INTC1007:00, deferring
(those three lines repeating)
```
`grep -A4 '(CAM' dsdt.dsl`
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
