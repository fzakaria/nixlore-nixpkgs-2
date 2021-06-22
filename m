From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 4B: u-boot gives up at first >2TB usb drive
Date: Tue, 22 Jun 2021 17:20:52 +0000
Message-ID: <127814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127814
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When booting RPi 4B from USB with multiple devices attached, nixos-shipped u-boot fails to recognize GPT on USB (MSD) drive which is >2TB in size but instead of trying other available drives, it falls back to TFTP and loops over about 16 different bootfile options. When it runs out, it drops to command line.

This is likely very closely related to #114157.

**To Reproduce**
Steps to reproduce the behavior:
1. install NixOS to RPI (https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi_4) on an external USB drive (<2TB)
2. connect one or more other USB drives, one of which must be >2TB
3. try to boot the board

**Expected behavior**
NixOS boots cleanly.

**RPi u-boot logs**
```
U-Boot 2021.04 (Apr 05 2021 - 15:03:29 +0000)

DRAM:  7.9 GiB
RPI 4 Model B (0xd03114)
MMC:   mmcnr@7e300000: 1, emmc2@7e340000: 0
Loading Environment from FAT... Card did not respond to voltage select! : -110
In:    serial
Out:   serial
Err:   serial
Net:   eth0: ethernet@7d580000
PCIe BRCM: link up, 5.0 Gbps x1 (SSC)
starting USB...
Bus xhci_pci: Register 5000420 NbrPorts 5
Starting the controller
USB XHCI 1.00
scanning bus xhci_pci for devices... 3 USB Device(s) found
       scanning usb for storage devices... 3 Storage Device(s) found
Hit any key to stop autoboot:  0
Card did not respond to voltage select! : -110
Card did not respond to voltage select! : -110

Device 0: Vendor: WDC WD40 Rev: 0125 Prod: EFRX-68N32N0
            Type: Hard Disk
            Capacity: not available
... is now current device
GPT: first_usable_lba incorrect: 22 > 0
find_valid_gpt: *** ERROR: Invalid GPT ***
GUID Partition Table Header signature is wrong: 0x5F6F727473696420 != 0x5452415020494645
find_valid_gpt: *** ERROR: Invalid Backup GPT ***

(... repeats about 60 times ...)

GPT: first_usable_lba incorrect: 22 > 0
find_valid_gpt: *** ERROR: Invalid GPT ***
GUID Partition Table Header signature is wrong: 0x5F6F727473696420 != 0x5452415020494645
find_valid_gpt: *** ERROR: Invalid Backup GPT ***
** Invalid partition 1 **
BOOTP broadcast 1
DHCP client bound to address 192.168.1.250 (2 ms)
*** Warning: no boot file name; using 'C0....img'
Using ethernet@7d... device
TFTP from server 192.168.1.1; our IP address is 192.168.1.250
Filename 'C0....img'.
Load address: 0x200000
Loading: T T T T T T T T T T
Retry count exceeded; starting again

( ... repeats about 15  times with different Filenames ... )

BOOTP broadcast 1
DHCP client bound to address 192.168.1.250 (2 ms)
Using ethernet@7d580000 device
TFTP from server 192.168.1.1; our IP address is 192.168.1.250
Filename 'boot.scr.uimg'.
Load address: 0x80000
Loading: T T T T T T T T T T
Retry count exceeded; starting again
U-Boot>

```
**Additional context**
I'm using an external 4-drive USB box with 3 disks in it - two HDDs >2TB and one 60GB SSD. U-boot itself and the `/boot` partition live on the SSD. In fact RPI firmware recognizes the drive and loads u-boot from it. That means u-boot doesn't even recognize the drive it's being started from.

Listing usb devices from u-boot command line shows only one disk (out of 3):
```
U-Boot> usb info

(... skipping non-disks ...)

3: Mass Storage,  USB Revision 3.0
 - JMicron USB to ATA/ATAPI Bridge 152D00539000
 - Class: (from Interface) Mass Storage
 - PacketSize: 512  Configurations: 1
 - Vendor: 0x152d  Product 0x0567 Version 2.5
   Configuration: 1
   - Interfaces: 1 Self Powered 2mA
     Interface: 0
     - Alternate Setting 0, Endpoints: 2
     - Class Mass Storage, Transp. SCSI, Bulk only
     - Endpoint 1 In Bulk MaxPacket 1024
     - Endpoint 2 Out Bulk MaxPacket 1024

U-Boot> usb dev 0x0567

Device 0: Vendor: WDC WD40 Rev: 0125 Prod: EFRX-68N32N0
            Type: Hard Disk
            Capacity: not available
... is now current device
```
**Notify maintainers**
@dezgeg
@samueldr
@lopsided98

**Metadata**
N/A, the system doesn't boot.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - "pkgs/misc/uboot"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127814
