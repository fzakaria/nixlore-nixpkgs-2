From: "fkeglevich" <fkeglevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 09 Sep 2025 19:46:20 +0000
Message-ID: <225743.c3272056387@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3272056387
X-GitHub-Login: fkeglevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I also have a **Dell XPS 13 Plus (9320)** and my camera is not working on **NixOS 25.5**.

The camera only outputs a black image, if I put this code on my configuration.nix:

`  hardware.ipu6 = {
    enable = true;
    platform = "ipu6ep";
  };`

If I remove the code above, it works only in Gnome's Snapshot, but I get really weird _seems-uncalibrated_ colors... 

And no sucess while trying the other suggestions on this thread :(

Does anyone have found a solution to get a working camera on Snapshot (and other apps, like Chromium, Zoom, etc...)? 😢 


My results (with `  hardware.ipu6 = {
    enable = true;
    platform = "ipu6ep";
  };` in my configuration.nix):

```
uname -a
Linux shantry-pc 6.12.42 #1-NixOS SMP PREEMPT_DYNAMIC Fri Aug 15 10:14:14 UTC 2025 x86_64 GNU/Linux
```

```
nixos-version
25.05.808472.a58390ab6f1a (Warbler)
```

```
lsmod | grep -Ei "int3472|ipu"
intel_ipu6_psys       122880  0
intel_ipu6_isys       143360  6
videobuf2_dma_sg       24576  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       98304  4 videobuf2_v4l2,intel_ipu6_isys,videobuf2_dma_sg,videobuf2_memops
intel_ipu6             94208  10 intel_ipu6_isys,intel_ipu6_psys
ipu_bridge             24576  3 intel_ipu6,ivsc_csi,intel_ipu6_isys
v4l2_fwnode            32768  8 ov01a10,ivsc_csi,intel_ipu6_isys
intel_skl_int3472_tps68470    20480  0
v4l2_async             32768  4 v4l2_fwnode,ov01a10,ivsc_csi,intel_ipu6_isys
videodev              405504  18 v4l2_async,v4l2_fwnode,videobuf2_v4l2,ov01a10,ivsc_csi,v4l2loopback,intel_ipu6_isys
intel_skl_int3472_discrete    28672  0
mc                     90112  9 v4l2_async,videodev,videobuf2_v4l2,ov01a10,ivsc_csi,intel_ipu6_isys,videobuf2_common
intel_skl_int3472_common    12288  2 intel_skl_int3472_tps68470,intel_skl_int3472_discrete
led_class              20480  5 videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete

```

```
sudo dmesg | grep -Ei "int3472|ipu"
[    0.006051] ACPI: SSDT 0x000000005D765000 000150 (v02 INTEL  IpuSsdt  00001000 INTL 20200717)
[    3.649294] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[    3.658633] int3472-discrete INT3472:06: GPIO type 0x02 unknown; the sensor may not work
[    3.751949] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    3.752131] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.756759] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.757666] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.760372] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.761634] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.765388] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.769198] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.772682] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.779297] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.782715] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.783430] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.787026] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.795556] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.798395] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.840649] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.842820] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.843221] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.845287] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.874931] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.877012] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.924486] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.927709] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.954406] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.956533] intel-ipu6 0000:00:05.0: FW version: 20230925
[    3.967767] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    3.971397] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.046248] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.048290] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.130633] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.133660] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.215477] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.217475] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.220659] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.222736] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.223099] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.225120] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.233378] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.235400] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.276433] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.278591] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.308980] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.311557] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.419351] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.421525] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.570260] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.572415] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.572874] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.574915] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.581845] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.583901] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.584264] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.586355] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.594234] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.596891] intel-ipu6 0000:00:05.0: FW version: 20230925
[    4.597262] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    4.599283] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.188700] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    5.194172] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.217994] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    5.222149] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.222848] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    5.226262] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.230087] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    5.233734] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.235266] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    5.238712] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.239814] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    5.241898] intel-ipu6 0000:00:05.0: FW version: 20230925
[    5.305643] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[    5.307796] intel-ipu6 0000:00:05.0: FW version: 20230925
[   15.427561] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[   15.433143] intel-ipu6 0000:00:05.0: FW version: 20230925
[   15.433569] pci 0000:00:05.0: deferred probe pending: intel-ipu6: IPU6 bridge init failed
[   15.831183] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[   15.836901] intel-ipu6 0000:00:05.0: FW version: 20230925
[   15.862738] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[   15.871518] intel-ipu6 0000:00:05.0: FW version: 20230925
[   15.876039] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode touch 0x0 mask 0xff
[   15.888174] intel-ipu6 0000:00:05.0: FW version: 20230925
[   15.898101] intel-ipu6 0000:00:05.0: Found supported sensor OVTI01A0:00
[   15.898339] intel-ipu6 0000:00:05.0: Connected 1 cameras
[   15.900011] intel-ipu6 0000:00:05.0: IPU6-v3[465d] hardware version 5
[   16.043555] intel_ipu6_psys.psys intel_ipu6.psys.40: pkg_dir entry count:8
[   16.043624] intel_ipu6_psys.psys intel_ipu6.psys.40: psys probe minor: 0
[13659.947976] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode
[26833.114517] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode
[95507.795602] intel-ipu6 0000:00:05.0: IPU6 in non-secure mode
```

```
grep -A4 '(CAM' dsdt.dsl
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
