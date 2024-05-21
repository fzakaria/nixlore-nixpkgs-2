From: "wasserpanther" <wasserpanther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 21 May 2024 10:19:22 +0000
Message-ID: <225743.c2122286449@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2122286449
X-GitHub-Login: wasserpanther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reporting failure
---

- device: `Dell Precision 5680`
- `Linux klotz 6.1.91 #1-NixOS SMP PREEMPT_DYNAMIC Fri May 17 09:56:25 UTC 2024 x86_64 GNU/Linux`
- `lsmod | grep -Ei "int3472|ipu"`
```
intel_ipu6_isys 135168 0 - Live 0x0000000000000000 (O)
videobuf2_dma_contig 20480 1 intel_ipu6_isys, Live 0x0000000000000000
videobuf2_v4l2 36864 1 intel_ipu6_isys, Live 0x0000000000000000
videobuf2_common 65536 4 intel_ipu6_isys,videobuf2_dma_contig,videobuf2_memops,videobuf2_v4l2, Live 0x0000000000000000
intel_ipu6_psys 98304 0 - Live 0x0000000000000000 (O)
intel_skl_int3472_tps68470 20480 0 - Live 0x0000000000000000
intel_ipu6 106496 2 intel_ipu6_isys,intel_ipu6_psys, Live 0x0000000000000000 (O)
v4l2_fwnode 32768 2 intel_ipu6_isys,ov02c10, Live 0x0000000000000000
v4l2_async 28672 3 intel_ipu6_isys,ov02c10,v4l2_fwnode, Live 0x0000000000000000
intel_skl_int3472_discrete 16384 0 - Live 0x0000000000000000
videodev 282624 7 intel_ipu6_isys,ov02c10,videobuf2_v4l2,videobuf2_common,v4l2_async,v4l2loopback, Live 0x0000000000000000
mc 73728 7 snd_usb_audio,intel_ipu6_isys,ov02c10,videobuf2_v4l2,videobuf2_common,v4l2_async,videodev, Live 0x0000000000000000
firmware_class 49152 19 r8152,btusb,btrtl,btbcm,btintel,btmtk,intel_ipu6_isys,snd_sof,snd_hda_intel,intel_ipu6_psys,iwlwifi,mei_vsc,nvidia,cfg80211,intel_ipu6,xhci_pci_renesas,i915,drm_display_helper,drm, Live 0x0000000000000000
```
- `dmesg | grep -Ei "int3472|ipu"`
```
[    0.004935] ACPI: SSDT 0x000000005D744000 000150 (v02 INTEL  IpuSsdt  00001000 INTL 20200717)
[   20.460007] int3472-discrete INT3472:01: INT3472 seems to have no dependents.
[   20.464698] int3472-discrete INT3472:06: No sensor module config
[   20.466254] int3472-discrete INT3472:06: error -EINVAL: Failed to map regulator to sensor
[   20.467851] int3472-discrete: probe of INT3472:06 failed with error -22
[   20.508519] intel-ipu6 0000:00:05.0: enabling device (0000 -> 0002)
[   20.508635] intel-ipu6 0000:00:05.0: Device 0xa75d (rev: 0x0)
[   20.508646] intel-ipu6 0000:00:05.0: physical base address 0x644e000000
[   20.508647] intel-ipu6 0000:00:05.0: mapped as: 0x00000000640e0e03
[   20.508688] intel-ipu6 0000:00:05.0: IPU in secure mode
[   20.508689] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[   20.508690] intel-ipu6 0000:00:05.0: IPU camera mask = 0x0
[   20.525367] intel-ipu6 0000:00:05.0: IPC reset done
[   20.525368] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[   20.539634] intel-ipu6 0000:00:05.0: FW version: 20230102
[   20.556667] intel-ipu6 0000:00:05.0: Found supported sensor OVTI02C1:00
[   20.556801] intel-ipu6 0000:00:05.0: Connected 1 cameras
[   20.557458] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[   20.566975] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[   20.636898] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[   20.636922] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[   21.005766] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[   21.005955] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
[   22.182020] intel-ipu6-isys intel-ipu6-isys0: isys port open ready failed -16
[   22.182022] intel-ipu6-isys intel-ipu6-isys0: Device close failure: -16
```

Notes: Webcam shows up as "Intel MIPI Camera" but only a black image is shown (tested in Teams, Jitsi and Cheese)
