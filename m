From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bcachefs tests
Date: Sun, 10 Apr 2022 16:27:35 +0000
Message-ID: <156071.c1094307853@nixpkgs.nixlore.dev>
In-Reply-To: <156071@nixpkgs.nixlore.dev>
References: <156071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156071#issuecomment-1094307853
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it always stops right here.
```bash
boot-after-install # <<< NixOS Stage 1 >>>
boot-after-install # 
boot-after-install # loading module virtio_balloon...
boot-after-install # loading module virtio_console...
boot-after-install # loading module virtio_rng...
boot-after-install # loading module dm_mod...
boot-after-install # [    0.305132] device-mapper: ioctl: 4.45.0-ioctl (2021-03-22) initialised: dm-devel@redhat.com
boot-after-install # running udev...
boot-after-install # Starting version 249.7
boot-after-install # [    0.337524] rtc_cmos 00:05: RTC can wake from S4
boot-after-install # [    0.340005] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
boot-after-install # [    0.343127] serio: i8042 KBD port at 0x60,0x64 irq 1
boot-after-install # [    0.343424] serio: i8042 AUX port at 0x60,0x64 irq 12
boot-after-install # [    0.344377] rtc_cmos 00:05: registered as rtc0
boot-after-install # [    0.344641] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
boot-after-install # [    0.362190] Floppy drive(s): fd0 is 2.88M AMI BIOS
boot-after-install # [    0.373846] FDC 0 is a S82078B
boot-after-install # [    0.382553] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
boot-after-install # [    0.390823] SCSI subsystem initialized
boot-after-install # [    0.398064] ACPI: \_SB_.LNKC: Enabled at IRQ 11
boot-after-install # [    0.417220] ACPI: \_SB_.LNKD: Enabled at IRQ 10
boot-after-install # [    0.418678] scsi host0: ata_piix
boot-after-install # [    0.423674] scsi host1: ata_piix
boot-after-install # [    0.423895] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc100 irq 14
boot-after-install # [    0.424274] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc108 irq 15
boot-after-install # [    0.435306] ACPI: \_SB_.LNKA: Enabled at IRQ 10
boot-after-install # [    0.447185] ACPI: \_SB_.LNKB: Enabled at IRQ 11
boot-after-install # [    0.582279] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
boot-after-install # [    0.583557] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
boot-after-install # [    0.593416] virtio_blk virtio3: [vda] 16777216 512-byte logical blocks (8.59 GB/8.00 GiB)
boot-after-install # [    0.597429]  vda: vda1 vda2 vda3
boot-after-install # [    0.606978] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
boot-after-install # [    0.607379] cdrom: Uniform CD-ROM driver Revision: 3.20
boot-after-install # kbd_mode: KDSKBMODE: Inappropriate ioctl for device
boot-after-install # %Gstarting device mapper and LVM...
boot-after-install # [    0.828444] clocksource: Switched to clocksource acpi_pm
```
At first I thought it might be the same issue I had between using the unstable channel's bcachefs packages on the stable system, but it seems to be something entirely different, as I get the same issue even when running on release-21.11.
So, in the meantime, I'm commenting out ``bcachefsEncrypted`` and until we find a fix, go ahead and submit this for merge.
