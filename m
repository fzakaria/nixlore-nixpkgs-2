From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X server segfaults on start after updating to 22.05
Date: Thu, 02 Jun 2022 19:00:39 +0000
Message-ID: <175982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175982
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The X server segfaults and the system loops trying to restart it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Turn on computer

### Expected behavior
I should see a desktop shortly after boot.

### Additional context
```
Jun 02 11:32:24 mondorio /nix/store/v34n1p4bh17jpw4w1bamaxl1jk0hkiqb-gdm-42.0/libexec/gdm-x-session[1302]: (EE) Backtrace:
Jun 02 11:32:24 mondorio /nix/store/v34n1p4bh17jpw4w1bamaxl1jk0hkiqb-gdm-42.0/libexec/gdm-x-session[1302]: (EE) 0: /nix/store/9l4w5ahmyb8qlj7qdsrvggxd26cgiq17-xorg-server-21.1.3/bin/X (OsSigHandler+0x25) [0x5b4015]
Jun 02 11:32:24 mondorio /nix/store/v34n1p4bh17jpw4w1bamaxl1jk0hkiqb-gdm-42.0/libexec/gdm-x-session[1302]: (EE) 1: /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6 (__sigaction+0x40) [0x7f18955ef0e0]
Jun 02 11:32:24 mondorio /nix/store/v34n1p4bh17jpw4w1bamaxl1jk0hkiqb-gdm-42.0/libexec/gdm-x-session[1302]: (EE) 2: /nix/store/9l4w5ahmyb8qlj7qdsrvggxd26cgiq17-xorg-server-21.1.3/bin/X (InitOutput+0x4e4) [0x4876e4]
Jun 02 11:32:24 mondorio /nix/store/v34n1p4bh17jpw4w1bamaxl1jk0hkiqb-gdm-42.0/libexec/gdm-x-session[1302]: (EE) 3: /nix/store/9l4w5ahmyb8qlj7qdsrvggxd26cgiq17-xorg-server-21.1.3/bin/X (dix_main+0x194) [0x448664]
Jun 02 11:32:24 mondorio /nix/store/v34n1p4bh17jpw4w1bamaxl1jk0hkiqb-gdm-42.0/libexec/gdm-x-session[1302]: (EE) 4: /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6 (__libc_start_call_main+0x67) [0x7f18955db237]
Jun 02 11:32:24 mondorio /nix/store/v34n1p4bh17jpw4w1bamaxl1jk0hkiqb-gdm-42.0/libexec/gdm-x-session[1302]: (EE) 5: /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6 (__libc_start_main+0x85) [0x7f18955db2f5]
Jun 02 11:32:24 mondorio /nix/store/v34n1p4bh17jpw4w1bamaxl1jk0hkiqb-gdm-42.0/libexec/gdm-x-session[1302]: (EE) 6: /nix/store/9l4w5ahmyb8qlj7qdsrvggxd26cgiq17-xorg-server-21.1.3/bin/X (_start+0x21) [0x431ca1]
Jun 02 11:32:24 mondorio /nix/store/v34n1p4bh17jpw4w1bamaxl1jk0hkiqb-gdm-42.0/libexec/gdm-x-session[1302]: (EE)
Jun 02 11:32:24 mondorio /nix/store/v34n1p4bh17jpw4w1bamaxl1jk0hkiqb-gdm-42.0/libexec/gdm-x-session[1302]: (EE) Segmentation fault at address 0x4b1
```

The computer is a Lenovo ThinkPad X1 Extreme gen 1. It has Intel and Nvidia graphics, `lspci` output:
```
00:00.0 Host bridge: Intel Corporation 8th Gen Core Processor Host Bridge/DRAM Registers (rev 07)
00:01.0 PCI bridge: Intel Corporation 6th-10th Gen Core Processor PCIe Controller (x16) (rev 07)
00:02.0 VGA compatible controller: Intel Corporation CoffeeLake-H GT2 [UHD Graphics 630]
00:04.0 Signal processing controller: Intel Corporation Xeon E3-1200 v5/E3-1500 v5/6th Gen Core Processor Thermal Subsystem (rev 07)
00:08.0 System peripheral: Intel Corporation Xeon E3-1200 v5/v6 / E3-1500 v5 / 6th/7th/8th Gen Core Processor Gaussian Mixture Model
00:12.0 Signal processing controller: Intel Corporation Cannon Lake PCH Thermal Controller (rev 10)
00:14.0 USB controller: Intel Corporation Cannon Lake PCH USB 3.1 xHCI Host Controller (rev 10)
00:14.2 RAM memory: Intel Corporation Cannon Lake PCH Shared SRAM (rev 10)
00:14.3 Network controller: Intel Corporation Wireless-AC 9560 [Jefferson Peak] (rev 10)
00:15.0 Serial bus controller [0c80]: Intel Corporation Cannon Lake PCH Serial IO I2C Controller #0 (rev 10)
00:16.0 Communication controller: Intel Corporation Cannon Lake PCH HECI Controller (rev 10)
00:1b.0 PCI bridge: Intel Corporation Cannon Lake PCH PCI Express Root Port #17 (rev f0)
00:1b.4 PCI bridge: Intel Corporation Cannon Lake PCH PCI Express Root Port #21 (rev f0)
00:1d.0 PCI bridge: Intel Corporation Cannon Lake PCH PCI Express Root Port #9 (rev f0)
00:1e.0 Communication controller: Intel Corporation Cannon Lake PCH Serial IO UART Host Controller (rev 10)
00:1f.0 ISA bridge: Intel Corporation Cannon Lake LPC Controller (rev 10)
00:1f.3 Audio device: Intel Corporation Cannon Lake PCH cAVS (rev 10)
00:1f.4 SMBus: Intel Corporation Cannon Lake PCH SMBus Controller (rev 10)
00:1f.5 Serial bus controller [0c80]: Intel Corporation Cannon Lake PCH SPI Controller (rev 10)
00:1f.6 Ethernet controller: Intel Corporation Ethernet Connection (7) I219-LM (rev 10)
01:00.0 VGA compatible controller: NVIDIA Corporation GP107M [GeForce GTX 1050 Ti Mobile] (rev a1)
01:00.1 Audio device: NVIDIA Corporation GP107GL High Definition Audio Controller (rev a1)
04:00.0 PCI bridge: Intel Corporation JHL7540 Thunderbolt 3 Bridge [Titan Ridge 4C 2018] (rev 06)
05:00.0 PCI bridge: Intel Corporation JHL7540 Thunderbolt 3 Bridge [Titan Ridge 4C 2018] (rev 06)
05:01.0 PCI bridge: Intel Corporation JHL7540 Thunderbolt 3 Bridge [Titan Ridge 4C 2018] (rev 06)
05:02.0 PCI bridge: Intel Corporation JHL7540 Thunderbolt 3 Bridge [Titan Ridge 4C 2018] (rev 06)
05:04.0 PCI bridge: Intel Corporation JHL7540 Thunderbolt 3 Bridge [Titan Ridge 4C 2018] (rev 06)
06:00.0 System peripheral: Intel Corporation JHL7540 Thunderbolt 3 NHI [Titan Ridge 4C 2018] (rev 06)
3a:00.0 USB controller: Intel Corporation JHL7540 Thunderbolt 3 USB Controller [Titan Ridge 4C 2018] (rev 06)
71:00.0 Non-Volatile memory controller: Samsung Electronics Co Ltd NVMe SSD Controller SM981/PM981/PM983
```

Full boot log [here](https://gist.github.com/enolan/db423492cd6dff085ff5021a6a2a74e2), search for `gdm-x-session`. `configuration.nix` [here](https://gist.github.com/enolan/c73036f98cebb506723696efd04b3398).

### Notify maintainers
@vcunat @thiagokokada @Emantor @uri-canva 

### Metadata
I can't actually get a shell for `nix-shell -p nix-info --run "nix-info -m"` because of the boot loop. This happens on `22.05.379.08950a6e29c`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175982
