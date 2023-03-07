From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault running Android emulator provided by androidenv.composeAndroidPackages
Date: Tue, 07 Mar 2023 22:20:46 +0000
Message-ID: <219745.c1458952774@nixpkgs.nixlore.dev>
In-Reply-To: <219745@nixpkgs.nixlore.dev>
References: <219745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219745#issuecomment-1458952774
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. @Tanish2002 what GPU do you have and what driver are you using? Are you on Wayland or on X?

I'm on Wayland, using the `amdgpu` driver with a Radeon RX 6700 XT card:
```
$ lspci -v
09:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Navi 22 [Radeon RX 6700/6700 XT/6750 XT / 6800M/6850M XT] (rev c1) (prog-if 00 [VGA controller])
        Subsystem: ASRock Incorporation Device 5222
        Flags: bus master, fast devsel, latency 0, IRQ 100, IOMMU group 18
        Memory at d0000000 (64-bit, prefetchable) [size=256M]
        Memory at e0000000 (64-bit, prefetchable) [size=2M]
        I/O ports at e000 [size=256]
        Memory at fca00000 (32-bit, non-prefetchable) [size=1M]
        Expansion ROM at 000c0000 [disabled] [size=128K]
        Capabilities: <access denied>
        Kernel driver in use: amdgpu
        Kernel modules: amdgpu
```
I wonder if some other graphical driver would work.. I might have to try it out some time.
