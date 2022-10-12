From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2022.07 -> 2022.10
Date: Wed, 12 Oct 2022 00:58:34 +0000
Message-ID: <195240.c1275449106@nixpkgs.nixlore.dev>
In-Reply-To: <195240@nixpkgs.nixlore.dev>
References: <195240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195240#issuecomment-1275449106
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2022.10 also still fails to boot on my RockPro64. This is not a new problem and the last working version was 2021.04.

I have not previously had a chance to capture logs from the failure, so I am including them here. U-Boot appears to somehow prevent the kernel from initializing the eMMC.
```
Starting kernel ...

[    1.741614] rockchip-usb2phy ff770000.syscon:usb2phy@e450: failed to create phy
[    1.742633] rockchip-usb2phy ff770000.syscon:usb2phy@e460: failed to create phy

<<< NixOS Stage 1 >>>

running udev...
Starting version 251.4
[    2.507692] mmc2: error -110 whilst initialising MMC card
kbd_mode: KDSKBMODE: Inappropriate ioctl for device
starting device mapper and LVM...
waiting for device /dev/disk/by-uuid/5dd58fb9-dc7f-4b77-b14b-d53d370735a7 to appear....[    4.074324] sd 0:0:0:0: [sda] No Caching mode page found
[    4.074821] sd 0:0:0:0: [sda] Assuming drive cache: write through
.......[   13.536385] mmc2: Timeout waiting for hardware interrupt.
[   13.536873] mmc2: sdhci: ============ SDHCI REGISTER DUMP ===========
[   13.537437] mmc2: sdhci: Sys addr:  0x00000000 | Version:  0x00001002
[   13.538002] mmc2: sdhci: Blk size:  0x00007200 | Blk cnt:  0x00000001
[   13.538565] mmc2: sdhci: Argument:  0x00000000 | Trn mode: 0x00000013
[   13.539128] mmc2: sdhci: Present:   0x1fff0206 | Host ctl: 0x00000011
[   13.539691] mmc2: sdhci: Power:     0x0000000b | Blk gap:  0x00000080
[   13.540254] mmc2: sdhci: Wake-up:   0x00000000 | Clock:    0x00004e47
[   13.540817] mmc2: sdhci: Timeout:   0x0000000c | Int stat: 0x00000000
[   13.541379] mmc2: sdhci: Int enab:  0x03ff000b | Sig enab: 0x03ff000b
[   13.541942] mmc2: sdhci: ACmd stat: 0x00000000 | Slot int: 0x00000000
[   13.542505] mmc2: sdhci: Caps:      0x44edc880 | Caps_1:   0x800020f7
[   13.543068] mmc2: sdhci: Cmd:       0x0000083a | Max curr: 0x00000000
[   13.543631] mmc2: sdhci: Resp[0]:   0x00000900 | Resp[1]:  0xffffffff
[   13.544192] mmc2: sdhci: Resp[2]:   0x328f5903 | Resp[3]:  0x00d00f00
[   13.544755] mmc2: sdhci: Host ctl2: 0x00000000
[   13.545145] mmc2: sdhci: ADMA Err:  0x00000000 | ADMA Ptr: 0x05a8e200
[   13.545708] mmc2: sdhci: ============================================
[   13.547267] mmc2: error -110 whilst initialising MMC card
.[   13.969323] mmc2: error -110 whilst initialising MMC card
[   14.688557] mmc2: error -110 whilst initialising MMC card
...........
Timed out waiting for device /dev/disk/by-uuid/5dd58fb9-dc7f-4b77-b14b-d53d370735a7, trying to mount anyway.
mounting /dev/disk/by-uuid/5dd58fb9-dc7f-4b77-b14b-d53d370735a7 on /...
mount: mounting /dev/disk/by-uuid/5dd58fb9-dc7f-4b77-b14b-d53d370735a7 on /mnt-root/ failed: No such file or directory
```
