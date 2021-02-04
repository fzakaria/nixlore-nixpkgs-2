From: "jeblad" <jeblad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AX200 Bluetooth doesn't work on NixOS
Date: Thu, 04 Feb 2021 23:32:30 +0000
Message-ID: <93452.c773672617@nixpkgs.nixlore.dev>
In-Reply-To: <93452@nixpkgs.nixlore.dev>
References: <93452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93452#issuecomment-773672617
X-GitHub-Login: jeblad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a TP-Link AX3000/Archer TX50E, and it shows up in `lsusb` as “Intel Corp. AX200 Bluetooth”. In `dmesg` it reports after initialization a set of strings like

```bash
[*] Bluetooth: hci0: failed to disable LE scan: status 0x1f
[*] usb 5-1: new full-speed USB device number 36 using ohci-pci
[*] usb 5-1: New USB device found, idVendor=8087, idProduct=0029, bcdDevice= 0.01
[*] usb 5-1: New USB device strings: Mfr=0, Product=0, SerialNumber=0
[*] Bluetooth: hci0: Firmware revision 0.0 build 121 week 36 2020
```
This is dumped each 10 sec when I search for devices from Preferences.

This is on a pretty plain Ubuntu 20.10, `uname -a`reports “Linux chimera 5.8.0-41-generic #46-Ubuntu SMP Mon Jan 18 16:48:44 UTC 2021 x86_64 x86_64 x86_64 GNU/Linux” (Yes, it is a tripple core AMD and it is old)

I can do some limited debugging on this computer if necessary. It is a dual bot box, that also run Win10 Home. I should add that yes, Bluetooth do work in Windows.

Some writing on the net seems to indicate that the problems with this chip emerged around rollout of Ubuntu 19.10, and I wonder if BluetoothLE was included at the same time. That makes the LE scan error interesting. Something is inconsistent, and the chip is somehow reset. After that it does not work properly.

TP-Link AX3000/Archer TX50E is a PCIe x1 card with an additional USB interface for Bluetooth 5.0. I believe it is the same one as the TX3000, which is sold with additional items.
