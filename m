From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 16 Oct 2024 15:26:22 +0000
Message-ID: <225743.c2417170159@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2417170159
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR (#347918) landed in unstable: gave it a try, ~~but no luck unfortunately~~

~~reporting failure~~ I had it configured for the wrong architecture, see my next comment

- device: `Dell XPS 14 9440`
- `uname -a`: `Linux 6.11.3 #1-NixOS SMP PREEMPT_DYNAMIC Thu Oct 10 10:04:18 UTC 2024 x86_64 GNU/Linux`
- `nixos-version`: `24.11.20241014.a3c0b3b (Vicuna)`

lsmod | grep -Ei "int3472|ipu"
```
intel_ipu6_psys       118784  0
intel_ipu6_isys       139264  0
videobuf2_dma_contig    28672  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       94208  4 videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,videobuf2_memops
intel_ipu6             86016  2 intel_ipu6_isys,intel_ipu6_psys
intel_skl_int3472_tps68470    20480  0
ipu_bridge             24576  3 intel_ipu6,ivsc_csi,intel_ipu6_isys
v4l2_fwnode            32768  4 ov02c10,ivsc_csi,intel_ipu6_isys
v4l2_async             32768  4 v4l2_fwnode,ov02c10,ivsc_csi,intel_ipu6_isys
intel_skl_int3472_discrete    28672  0
videodev              393216  13 v4l2_async,v4l2_fwnode,videobuf2_v4l2,ov02c10,ivsc_csi,v4l2loopback,intel_ipu6_isys
mc                     90112  7 v4l2_async,videodev,videobuf2_v4l2,ov02c10,ivsc_csi,intel_ipu6_isys,videobuf2_common
led_class              20480  5 videodev,input_leds,iwlmvm,dell_laptop,intel_skl_int3472_discrete
```
dmesg | grep -Ei "int3472|ipu"
```
[  332.489046] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-4 error: Frame sync error
[  336.417112] intel_ipu6_isys.isys intel_ipu6.isys.40: csi2-4 error: Frame sync error
```
- `grep -A4 '(CAM' dsdt.dsl`:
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
