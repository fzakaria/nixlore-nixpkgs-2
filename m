From: "plan5" <plan5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 26 Mar 2025 08:21:12 +0000
Message-ID: <225743.c2753566379@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2753566379
X-GitHub-Login: plan5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Failure

- Device: Dell Latitude 7450
- `Linux localmachine 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64 GNU/Linux`
- `25.05beta770807.a84ebe20c6bc (Warbler)`

```
$ lsmod | grep -Ei "int3472|ipu"
intel_ipu6_psys       118784  0
intel_ipu6_isys       143360  0
videobuf2_dma_sg       24576  1 intel_ipu6_isys
intel_ipu6             90112  2 intel_ipu6_isys,intel_ipu6_psys
videobuf2_v4l2         40960  2 intel_ipu6_isys,uvcvideo
videobuf2_common       94208  6 videobuf2_vmalloc,videobuf2_v4l2,intel_ipu6_isys,uvcvideo,videobuf2_dma_sg,videobuf2_memops
ipu_bridge             24576  2 intel_ipu6,intel_ipu6_isys
intel_skl_int3472_tps68470    20480  0
v4l2_fwnode            32768  2 intel_ipu6_isys,ov02e10
v4l2_async             32768  3 v4l2_fwnode,intel_ipu6_isys,ov02e10
intel_skl_int3472_discrete    28672  0
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
videodev              397312  8 v4l2_async,v4l2_fwnode,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys,uvcvideo,ov02e10
mc                     90112  9 v4l2_async,videodev,snd_usb_audio,videobuf2_v4l2,intel_ipu6_isys,uvcvideo,videobuf2_common,ov02e10
led_class              20480  7 snd_hda_codec_generic,videodev,input_leds,wacom,iwlmvm,dell_laptop,intel_skl_int3472_discrete
```

```
$ sudo dmesg | grep -Ei "int3472|ipu"
[    0.005596] ACPI: SSDT 0x0000000051FDA000 0000F9 (v02 INTEL  IpuSsdt  00001000 INTL 20210930)
[  130.781245] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.781263] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.787981] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.787995] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.790983] int3472-discrete INT3472:0c: GPIO type 0x12 unknown; the sensor may not work
[  130.791010] int3472-discrete INT3472:0c: unknown \_SB.GPI0 pin number mismatch _DSM 17 resource 369
[  130.791012] int3472-discrete INT3472:0c: GPIO type 0x02 unknown; the sensor may not work
[  130.794506] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.794528] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.796502] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.796517] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.808227] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.808277] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.816830] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.816865] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.855884] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.855921] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.859878] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.859905] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.872959] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.872989] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.890830] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.890847] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.892263] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[  130.892516] intel-ipu6 0000:00:05.0: IPU6 in secure mode touch 0x80000000 mask 0x0
[  130.894314] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.894337] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.901699] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.901846] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.902214] intel-ipu6 0000:00:05.0: FW version: 20230925
[  130.903159] intel-ipu6 0000:00:05.0: Found supported sensor OVTI02E1:00
[  130.903223] intel-ipu6 0000:00:05.0: Connected 1 cameras
[  130.904593] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[  130.906455] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.906508] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.916769] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.916974] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.943257] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[  130.944123] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.944192] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.971841] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.972029] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.981156] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.981299] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.985391] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.985530] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.986886] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  130.986974] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  130.991008] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[  130.991018] intel-ipu6 0000:00:05.0: IPU6-v4[7d19] hardware version 6
[  131.004326] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.004364] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.024083] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.024120] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.042882] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.043030] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.066940] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.066954] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.072555] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.073742] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.109777] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.109794] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.129480] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.129569] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.165115] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.165134] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.181183] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.181261] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.214009] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.214085] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.241002] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.241029] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.305315] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.305345] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.364696] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.364737] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.409819] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.409843] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.442226] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.442250] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.471513] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.471532] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.601156] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.601220] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.657440] intel_ipu6_psys.psys intel_ipu6.psys.40: pkg_dir entry count:8
[  131.660538] intel_ipu6_psys.psys intel_ipu6.psys.40: psys probe minor: 0
[  131.704023] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.704071] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.728779] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.729060] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.746459] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.746548] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.770664] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.770691] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.791212] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.791228] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.819179] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.819208] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  131.925584] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  131.927721] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  132.403697] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  132.403719] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  132.408489] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  132.408552] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  132.432699] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  132.432902] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  132.450969] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  132.451023] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  132.937270] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  132.937292] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  132.955855] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  132.955876] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[  213.393041] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[  213.393067] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[ 3222.957455] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[ 3222.957494] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[ 3222.964439] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[ 3222.964458] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[ 3222.965371] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[ 3222.965389] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[ 3222.999917] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[ 3222.999941] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[ 3223.001515] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[ 3223.001534] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[ 3223.807085] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[ 3223.807128] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[20123.234347] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[20123.234369] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[20123.418702] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[20123.418742] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[20123.858190] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[20123.858243] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[20123.860065] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[20123.860078] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[20123.914733] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[20123.914760] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[20123.916059] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[20123.916076] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[20124.143259] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[20124.143282] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[20124.380651] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[20124.380683] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[20124.421625] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[20124.424630] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[57041.341758] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[57043.777982] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[57043.778050] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[57043.787909] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[57043.787924] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[57044.480026] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[57044.480065] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[57044.790976] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[57044.791037] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[57046.640470] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[57046.640535] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[86962.232228] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[86962.232255] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[86962.396021] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[86962.396068] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[86962.839931] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[86962.839972] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[86962.841399] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[86962.841426] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[86962.894212] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[86962.894239] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[86963.098778] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[86963.098818] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[86963.333974] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[86963.333990] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[86963.374491] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[86963.374665] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[86963.379813] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[86963.379838] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172688.137913] intel-ipu6 0000:00:05.0: IPU6 in secure mode
[172694.641230] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172694.641249] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172694.642820] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172694.642838] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172695.339509] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172695.339532] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172695.340490] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172695.340509] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172695.649280] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172695.649303] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172697.387025] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172697.387054] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172703.167124] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172703.167162] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172703.274160] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172703.274194] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172703.712995] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172703.713029] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172703.714848] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172703.714877] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172703.768573] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172703.768598] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172703.984912] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172703.984945] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172703.986923] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172703.986957] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172704.247127] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172704.247160] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172704.286249] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172704.286365] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
[172704.290549] int3472-discrete INT3472:01: GPIO type 0x12 unknown; the sensor may not work
[172704.290685] int3472-discrete INT3472:01: cannot find GPIO chip INTC10D1:00, deferring
```

```
$ grep -A4 '(CAM' dsdt.dsl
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
