From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Thu, 27 Apr 2023 22:49:06 +0000
Message-ID: <228586.c1526673843@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1526673843
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My dual GPU setup might be causing issues:
- RX 6800 XT in first slot (this is where my monitor is plugged in)
- GTX 1060 in second slot (no display cable is connected to this GPU, it's headless and the driver is even blacklisted: `boot.blacklistedKernelModules = [ "nouveau" ];`)

The second GPU isn't actually registered as intended:
```console
$ head /sys/class/drm/*/status
==> /sys/class/drm/card0-DP-1/status <==
disconnected

==> /sys/class/drm/card0-DP-2/status <==
disconnected

==> /sys/class/drm/card0-DP-3/status <==
connected

==> /sys/class/drm/card0-HDMI-A-1/status <==
disconnected
```
I've even forced wl-roots to use my primary GPU as the rendering device: `WLR_DRM_DEVICES=/dev/dri/card0`

Yet the system decided to make my secondary GPU the primary card?
```console
$ nix-shell -p hwinfo --run "sudo hwinfo --gfxcard"
07: PCI c00.0: 0300 VGA compatible controller (VGA)             
  [Created at pci.386]
  Unique ID: zb5c.sSilj9OVYpA
  Parent ID: nKpy.wfd8oV4+v2B
  SysFS ID: /devices/pci0000:00/0000:00:03.2/0000:0c:00.0
  SysFS BusID: 0000:0c:00.0
  Hardware Class: graphics card
  Model: "nVidia GP106 [GeForce GTX 1060 6GB]"
  Vendor: pci 0x10de "nVidia Corporation"
  Device: pci 0x1c03 "GP106 [GeForce GTX 1060 6GB]"
  SubVendor: pci 0x1043 "ASUSTeK Computer Inc."
  SubDevice: pci 0x8618 
  Revision: 0xa1
  Memory Range: 0xfb000000-0xfbffffff (rw,non-prefetchable)
  Memory Range: 0x7c20000000-0x7c2fffffff (ro,non-prefetchable)
  Memory Range: 0x7c30000000-0x7c31ffffff (ro,non-prefetchable)
  I/O Ports: 0xd000-0xdfff (rw)
  Memory Range: 0xfc000000-0xfc07ffff (ro,non-prefetchable,disabled)
  IRQ: 255 (no events)
  Module Alias: "pci:v000010DEd00001C03sv00001043sd00008618bc03sc00i00"
  Config Status: cfg=new, avail=yes, need=no, active=unknown
  Attached to: #28 (PCI bridge)

17: PCI b00.0: 0300 VGA compatible controller (VGA)
  [Created at pci.386]
  Unique ID: IluS.iJAqUsK3O8D
  Parent ID: cuhJ.CS5kfnTSviA
  SysFS ID: /devices/pci0000:00/0000:00:03.1/0000:09:00.0/0000:0a:00.0/0000:0b:00.0
  SysFS BusID: 0000:0b:00.0
  Hardware Class: graphics card
  Model: "ATI Navi 21 [Radeon RX 6800/6800 XT / 6900 XT]"
  Vendor: pci 0x1002 "ATI Technologies Inc"
  Device: pci 0x73bf "Navi 21 [Radeon RX 6800/6800 XT / 6900 XT]"
  SubVendor: pci 0x1462 "Micro-Star International Co., Ltd. [MSI]"
  SubDevice: pci 0x3951 
  Revision: 0xc1
  Driver: "amdgpu"
  Driver Modules: "amdgpu"
  Memory Range: 0x7800000000-0x7bffffffff (ro,non-prefetchable)
  Memory Range: 0x7c00000000-0x7c0fffffff (ro,non-prefetchable)
  I/O Ports: 0xe000-0xefff (rw)
  Memory Range: 0xfcb00000-0xfcbfffff (rw,non-prefetchable)
  Memory Range: 0xfcc00000-0xfcc1ffff (ro,non-prefetchable,disabled)
  IRQ: 131 (675046 events)
  Module Alias: "pci:v00001002d000073BFsv00001462sd00003951bc03sc00i00"
  Config Status: cfg=new, avail=yes, need=no, active=unknown
  Attached to: #23 (PCI bridge)

Primary display adapter: #7
```
