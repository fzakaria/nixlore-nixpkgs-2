From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 01 Jun 2024 05:12:28 +0000
Message-ID: <225743.c2143298896@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2143298896
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reporting failure with https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1984955853

- Device: Dell XPS 9315
 - uname -a: Linux gecko 6.1.91 #1-NixOS SMP PREEMPT_DYNAMIC Fri May 17 09:56:25 UTC 2024 x86_64 GNU/Linux
    nixos-version: 23.11.20240518.e7cc617 (Tapir)

Note that I dowrgraded from `nixos-unstable` to `23.11` following comment https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2119466759

I've tried:

- Using https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1984955853 with `nixos-unstable`, and `23.11` (`    nixpkgs.url = "github:nixos/nixpkgs/e7cc61784ddf";`)
- Using @flokli (hi!) solution from https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1916499267
- Using the currently available `hardware.ipu6` option (with `platform = "ipu6ep"`) with different version of nixos.

Everytime I do have a camera listed in browser, but it is always black with 0 fps. When using @flokli solution, when opening `qcam`, the verbosity options lists me the camera in terminal, but the camera selection dropdown is empty.


With my latest attempt (e.g. https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1984955853 using nixos 23.11)

```
lsmod | grep -Ei "int3472|ipu"
intel_ipu6_isys       135168  0
videobuf2_dma_contig    20480  1 intel_ipu6_isys
videobuf2_v4l2         36864  1 intel_ipu6_isys
videobuf2_common       65536  4 videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,videobuf2_memops
intel_ipu6_psys        98304  0
intel_ipu6            106496  2 intel_ipu6_isys,intel_ipu6_psys
intel_skl_int3472_tps68470    20480  0
v4l2_fwnode            32768  2 ov01a10,intel_ipu6_isys
intel_skl_int3472_discrete    16384  0
v4l2_async             28672  3 v4l2_fwnode,ov01a10,intel_ipu6_isys
videodev              282624  7 v4l2_async,videobuf2_v4l2,ov01a10,v4l2loopback,intel_ipu6_isys,videobuf2_common
mc                     73728  6 v4l2_async,videodev,videobuf2_v4l2,ov01a10,intel_ipu6_isys,videobuf2_common
firmware_class         49152  17 btrtl,snd_hda_intel,intel_ipu6,xhci_pci_renesas,btmtk,snd_sof,drm_display_helper,mei_vsc,intel_ipu6_isys,btintel,btbcm,iwlwifi,btusb,i915,intel_ipu6_psys,cfg80211,drm
```

```
dmesg | grep -Ei "int3472|ipu"
[    0.006824] ACPI: SSDT 0x000000005D75F000 000150 (v02 INTEL  IpuSsdt  00001000 INTL 20200717)
[    9.774670] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[    9.783850] int3472-discrete INT3472:06: GPIO type 0x02 unknown; the sensor may not work
[    9.857166] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[    9.858573] intel-ipu6 0000:00:05.0: Device 0x465d (rev: 0x6)
[    9.858613] intel-ipu6 0000:00:05.0: physical base address 0x6076000000
[    9.858616] intel-ipu6 0000:00:05.0: mapped as: 0x0000000053a580c3
[    9.859840] intel-ipu6 0000:00:05.0: Unable to set secure mode
[    9.859846] intel-ipu6 0000:00:05.0: IPU in non-secure mode
[    9.859849] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    9.859854] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    9.861770] intel-ipu6 0000:00:05.0: Skip ipc reset for non-secure mode
[    9.861776] intel-ipu6 0000:00:05.0: IPC reset done
[    9.861779] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    9.895194] intel-ipu6 0000:00:05.0: FW version: 20230102
[    9.897942] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[   10.079820] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[   10.080184] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
[   25.186188] ipu own camera failed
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
