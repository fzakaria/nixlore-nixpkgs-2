From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Fri, 28 Oct 2022 03:57:53 +0000
Message-ID: <123725.c1294419747@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1294419747
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir I finally got my spare SD card(s) and I went ahead and booted my Pi with your minimal example. Thanks for the guidance on using it. Sure enough, I run into the same Bluetooth issues. Adding `hardware.enableRedistributableFirmware = true;` and rebuilding the system with the flake didn't help.

I compared dmesg output between my known-good system and the minimal example system. Here's the two outputs:

Known good:
```
[   11.921327] Bluetooth: HCI device and connection manager initialized
[   11.921345] Bluetooth: HCI socket layer initialized
[   11.921364] Bluetooth: L2CAP socket layer initialized
[   11.921383] Bluetooth: SCO socket layer initialized
[   12.073632] Bluetooth: HCI UART driver ver 2.3
[   12.073653] Bluetooth: HCI UART protocol H4 registered
[   12.073658] Bluetooth: HCI UART protocol BCSP registered
[   12.073741] Bluetooth: HCI UART protocol LL registered
[   12.076474] Bluetooth: HCI UART protocol Three-wire (H5) registered
[   12.079804] Bluetooth: HCI UART protocol Broadcom registered
[   12.441954] Bluetooth: hci0: BCM: chip id 107
[   12.442231] Bluetooth: hci0: BCM: features 0x2f
[   12.443316] Bluetooth: hci0: BCM4345C0
[   12.443335] Bluetooth: hci0: BCM4345C0 (003.001.025) build 0000
[   12.456244] Bluetooth: hci0: BCM4345C0 'brcm/BCM4345C0.hcd' Patch
[   13.144837] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   13.144857] Bluetooth: BNEP filters: protocol multicast
[   13.144877] Bluetooth: BNEP socket layer initialized
[   13.167354] Bluetooth: hci0: BCM43455 37.4MHz Raspberry Pi 3+
[   13.167377] Bluetooth: hci0: BCM4345C0 (003.001.025) build 0342
```

btpi (with `enableRedistributableFirmware`):

```
[    9.122898] Bluetooth: Core ver 2.22
[    9.140820] Bluetooth: HCI device and connection manager initialized
[    9.141508] Bluetooth: HCI socket layer initialized
[    9.141536] Bluetooth: L2CAP socket layer initialized
[    9.141972] Bluetooth: SCO socket layer initialized
# btattach
[  437.675481] uart-pl011 fe201000.serial: no DMA platform data
[  437.705865] Bluetooth: HCI UART driver ver 2.3
[  437.710439] Bluetooth: HCI UART protocol H4 registered
[  437.715687] Bluetooth: HCI UART protocol BCSP registered
[  437.721161] Bluetooth: HCI UART protocol LL registered
[  437.726454] Bluetooth: HCI UART protocol Three-wire (H5) registered
[  437.733011] Bluetooth: HCI UART protocol Broadcom registered
[  437.738863] Bluetooth: HCI UART protocol QCA registered
[  439.777322] Bluetooth: hci0: command 0x0c03 tx timeout
[  447.969540] Bluetooth: hci0: BCM: Reset failed (-110)
```

I also confirmed that switching to the non-rpi4 kernel (I tried with `linuxPackages_latest`) works just fine:
```
[   14.071134] Bluetooth: Core ver 2.22
[   14.071328] Bluetooth: HCI device and connection manager initialized
[   14.071352] Bluetooth: HCI socket layer initialized
[   14.071363] Bluetooth: L2CAP socket layer initialized
[   14.071404] Bluetooth: SCO socket layer initialized
[   14.397969] Bluetooth: HCI UART driver ver 2.3
[   14.402607] Bluetooth: HCI UART protocol H4 registered
[   14.407929] Bluetooth: HCI UART protocol BCSP registered
[   14.490109] Bluetooth: HCI UART protocol LL registered
[   14.497315] Bluetooth: HCI UART protocol Broadcom registered
[   14.565484] Bluetooth: HCI UART protocol QCA registered
[   14.573000] Bluetooth: HCI UART protocol Marvell registered
[   14.912586] Bluetooth: hci0: BCM: chip id 107
[   14.922423] Bluetooth: hci0: BCM: features 0x2f
[   14.928848] Bluetooth: hci0: BCM4345C0
[   14.928870] Bluetooth: hci0: BCM4345C0 (003.001.025) build 0000
[   14.946924] Bluetooth: hci0: BCM4345C0 'brcm/BCM4345C0.hcd' Patch
[   15.230121] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   15.235649] Bluetooth: BNEP socket layer initialized
[   15.765508] Bluetooth: hci0: BCM: features 0x2f
[   15.771862] Bluetooth: hci0: BCM43455 37.4MHz Raspberry Pi 3+
[   15.777712] Bluetooth: hci0: BCM4345C0 (003.001.025) build 0342
[   15.802863] Bluetooth: MGMT ver 1.22
```

So now I am very interested how I have my known-good system working with the rpi4 kernel but I can't get it to boot with the normal kernel...

I haven't tried 
> taking your existing, working system (after taking a backup!) and deploy the minimal flake with nixos-rebuild

Is relying on being able to boot the previous generation a sufficient backup? 🤔

I hope we can work together to figure this out. Hopefully others will chime in if they know something or have any suggestions.
