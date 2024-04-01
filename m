From: "ChocolateLoverRaj" <ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 01 Apr 2024 05:00:17 +0000
Message-ID: <225743.c2029161117@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2029161117
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## reporting failure
Device: HP Elite Dragonfly Chromebook (code name is `Redrix`)
`Linux nixos 6.6.23 #1-NixOS SMP PREEMPT_DYNAMIC Tue Mar 26 22:22:53 UTC 2024 x86_64 GNU/Linux`
NixOS: `24.05pre604424.d8fe5e6c92d0 (Uakari)`
`lsmod | grep -Ei "int3472|ipu"`:
```
intel_ipu6_isys       167936  0
videobuf2_dma_contig    28672  1 intel_ipu6_isys
videobuf2_v4l2         40960  1 intel_ipu6_isys
videobuf2_common       94208  4 videobuf2_dma_contig,videobuf2_v4l2,intel_ipu6_isys,videobuf2_memops
intel_ipu6_psys       126976  0
intel_ipu6            143360  2 intel_ipu6_isys,intel_ipu6_psys
v4l2_fwnode            32768  2 hi556,intel_ipu6_isys
v4l2_async             32768  3 v4l2_fwnode,hi556,intel_ipu6_isys
videodev              393216  7 v4l2_async,v4l2_fwnode,hi556,videobuf2_v4l2,v4l2loopback,intel_ipu6_isys
mc                     90112  6 v4l2_async,videodev,hi556,videobuf2_v4l2,intel_ipu6_isys,videobuf2_common
firmware_class         57344  16 btrtl,snd_hda_intel,intel_ipu6,xhci_pci_renesas,btmtk,snd_sof,drm_display_helper,intel_ipu6_isys,btintel,btbcm,iwlwifi,btusb,snd_soc_max98390,i915,intel_ipu6_psys,cfg80211
```
`dmesg | grep -Ei "int3472|ipu"`:
```
[    2.904231] intel-ipu6 0000:00:05.0: Device 0x465d (rev: 0x4)
[    2.904252] intel-ipu6 0000:00:05.0: physical base address 0x82000000
[    2.904253] intel-ipu6 0000:00:05.0: mapped as: 0x000000003f921636
[    2.904366] intel-ipu6 0000:00:05.0: IPU in secure mode
[    2.904369] intel-ipu6 0000:00:05.0: IPU secure touch = 0x0
[    2.904371] intel-ipu6 0000:00:05.0: IPU camera mask = 0xff
[    2.921342] intel-ipu6 0000:00:05.0: IPC reset done
[    2.921346] intel-ipu6 0000:00:05.0: cpd file name: intel/ipu6ep_fw.bin
[    2.942131] intel-ipu6 0000:00:05.0: FW version: 20230102
[    2.948323] intel-ipu6 0000:00:05.0: Sending BOOT_LOAD to CSE
[    2.961038] intel-ipu6 0000:00:05.0: Sending AUTHENTICATE_RUN to CSE
[    3.028683] intel-ipu6 0000:00:05.0: CSE authenticate_run done
[    3.028715] intel-ipu6 0000:00:05.0: IPU6-v3 driver version 1.0
[    3.273904] intel-ipu6-psys intel-ipu6-psys0: pkg_dir entry count:8
[    3.274031] intel-ipu6-psys intel-ipu6-psys0: psys probe minor: 0
[    3.363412] intel-ipu6-isys intel-ipu6-isys0: bind hi556 2-0020 nlanes is 2 port is 2
[    3.363711] intel-ipu6-isys intel-ipu6-isys0: All sensor registration completed.
```
Notes: Intel MIPI Camera shows up as a camera in `/dev/video9`. A black rectangle with 0FPS shows up if I try to use it. My camera works when using the [open source ipu6 webcam on Fedora](https://copr.fedorainfracloud.org/coprs/jwrdegoede/ipu6-softisp/).
