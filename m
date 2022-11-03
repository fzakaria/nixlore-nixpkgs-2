From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbStorage: init
Date: Thu, 03 Nov 2022 21:53:17 +0000
Message-ID: <185688.c1302717789@nixpkgs.nixlore.dev>
In-Reply-To: <185688@nixpkgs.nixlore.dev>
References: <185688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185688#issuecomment-1302717789
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There should be no downsides. This is a probable miscommunication between libata and usb-storage maintainers. Beacuse libata enables manage_start_stop by default for internal drives.

Yes, looking at my own system, all sata drives have it set, whereas USB drives (spinning disks and flash memory) don't have it set:
```
$ grep -rn --include manage_start_stop . /sys/devices/
/sys/devices/pci0000:00/0000:00:1f.2/ata8/host7/target7:0:0/7:0:0:0/scsi_disk/7:0:0:0/manage_start_stop:1:1
/sys/devices/pci0000:00/0000:00:1f.2/ata6/host5/target5:0:0/5:0:0:0/scsi_disk/5:0:0:0/manage_start_stop:1:1
/sys/devices/pci0000:00/0000:00:11.4/ata1/host0/target0:0:0/0:0:0:0/scsi_disk/0:0:0:0/manage_start_stop:1:1
/sys/devices/pci0000:00/0000:00:11.4/ata4/host3/target3:0:0/3:0:0:0/scsi_disk/3:0:0:0/manage_start_stop:1:1
/sys/devices/pci0000:00/0000:00:11.4/ata2/host1/target1:0:0/1:0:0:0/scsi_disk/1:0:0:0/manage_start_stop:1:1
/sys/devices/pci0000:00/0000:00:11.4/ata3/host2/target2:0:0/2:0:0:0/scsi_disk/2:0:0:0/manage_start_stop:1:1
/sys/devices/pci0000:00/0000:00:14.0/usb3/3-6/3-6:1.0/host10/target10:0:0/10:0:0:0/scsi_disk/10:0:0:0/manage_start_stop:1:0
/sys/devices/pci0000:00/0000:00:14.0/usb3/3-5/3-5:1.0/host12/target12:0:0/12:0:0:0/scsi_disk/12:0:0:0/manage_start_stop:1:0
/sys/devices/pci0000:00/0000:00:14.0/usb3/3-3/3-3:1.0/host11/target11:0:0/11:0:0:0/scsi_disk/11:0:0:0/manage_start_stop:1:0
```
