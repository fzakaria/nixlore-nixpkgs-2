From: "umeat" <umeat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't detect monitors via DisplayLink usb-c dock
Date: Tue, 19 Jul 2022 05:11:24 +0000
Message-ID: <182048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182048
X-GitHub-Login: umeat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DisplayLink dock works for all other peripheral devices, but monitors are not detected. This used to work, not sure when it stopped as I hadn't used the dock for several months with many NixOS upgrades in between. The monitors work via the dock when I boot into Windows, just to rule out the hardware.

xrandr does not detect the two monitors which are plugged in to the dock.
```
$ xrandr --listproviders 
Providers: number : 1
Provider 0: id: 0x47 cap: 0xf, Source Output, Sink Output, Source Offload, Sink Offload crtcs: 3 outputs: 5 associated providers: 0 name:modesetting
```

I am using displaylink drivers:
```
  services.xserver = {
    enable = true;
    videoDrivers = [ "modesetting" "displaylink" ];
```

This is the jouralctl output when plugging in dock:
```
Jul 19 15:01:00 nosleep kernel: usb 1-2: new high-speed USB device number 15 using xhci_hcd
Jul 19 15:01:00 nosleep kernel: usb 1-2: New USB device found, idVendor=2109, idProduct=2813, bcdDevice=90.11
Jul 19 15:01:00 nosleep kernel: usb 1-2: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Jul 19 15:01:00 nosleep kernel: usb 1-2: Product: USB2.0 Hub
Jul 19 15:01:00 nosleep kernel: usb 1-2: Manufacturer: VIA Labs, Inc.
Jul 19 15:01:00 nosleep kernel: hub 1-2:1.0: USB hub found
Jul 19 15:01:00 nosleep kernel: hub 1-2:1.0: 4 ports detected
Jul 19 15:01:00 nosleep kernel: usb 2-2: new SuperSpeed USB device number 9 using xhci_hcd
Jul 19 15:01:00 nosleep kernel: usb 2-2: New USB device found, idVendor=2109, idProduct=0813, bcdDevice=90.11
Jul 19 15:01:00 nosleep kernel: usb 2-2: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Jul 19 15:01:00 nosleep kernel: usb 2-2: Product: USB3.0 Hub
Jul 19 15:01:00 nosleep kernel: usb 2-2: Manufacturer: VIA Labs, Inc.
Jul 19 15:01:00 nosleep kernel: hub 2-2:1.0: USB hub found
Jul 19 15:01:00 nosleep kernel: hub 2-2:1.0: 4 ports detected
Jul 19 15:01:00 nosleep kernel: usb 1-2.1: new high-speed USB device number 16 using xhci_hcd
Jul 19 15:01:01 nosleep kernel: usb 1-2.1: New USB device found, idVendor=2109, idProduct=2813, bcdDevice=90.11
Jul 19 15:01:01 nosleep kernel: usb 1-2.1: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Jul 19 15:01:01 nosleep kernel: usb 1-2.1: Product: USB2.0 Hub
Jul 19 15:01:01 nosleep kernel: usb 1-2.1: Manufacturer: VIA Labs, Inc.
Jul 19 15:01:01 nosleep kernel: hub 1-2.1:1.0: USB hub found
Jul 19 15:01:01 nosleep kernel: hub 1-2.1:1.0: 4 ports detected
Jul 19 15:01:01 nosleep kernel: usb 1-2.3: new low-speed USB device number 17 using xhci_hcd
Jul 19 15:01:01 nosleep kernel: usb 1-2.3: New USB device found, idVendor=17ef, idProduct=608c, bcdDevice= 1.14
Jul 19 15:01:01 nosleep kernel: usb 1-2.3: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Jul 19 15:01:01 nosleep kernel: usb 1-2.3: Product: Lenovo Calliope USB Keyboard
Jul 19 15:01:01 nosleep kernel: usb 1-2.3: Manufacturer: LiteOn
Jul 19 15:01:01 nosleep kernel: input: LiteOn Lenovo Calliope USB Keyboard as /devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.3/1-2.3:1.0/0003:17EF:608C.0009/input/input29
Jul 19 15:01:01 nosleep kernel: hid-generic 0003:17EF:608C.0009: input,hidraw0: USB HID v1.11 Keyboard [LiteOn Lenovo Calliope USB Keyboard] on usb-0000:00:14.0-2.3/input0
Jul 19 15:01:01 nosleep kernel: input: LiteOn Lenovo Calliope USB Keyboard System Control as /devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.3/1-2.3:1.1/0003:17EF:608C.000A/input/input30
Jul 19 15:01:01 nosleep kernel: usb 2-2.1: new SuperSpeed USB device number 10 using xhci_hcd
Jul 19 15:01:01 nosleep kernel: input: LiteOn Lenovo Calliope USB Keyboard Consumer Control as /devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.3/1-2.3:1.1/0003:17EF:608C.000A/input/input31
Jul 19 15:01:01 nosleep kernel: hid-generic 0003:17EF:608C.000A: input,hidraw1: USB HID v1.11 Device [LiteOn Lenovo Calliope USB Keyboard] on usb-0000:00:14.0-2.3/input1
Jul 19 15:01:01 nosleep systemd-logind[728]: Watching system buttons on /dev/input/event10 (LiteOn Lenovo Calliope USB Keyboard System Control)
Jul 19 15:01:01 nosleep systemd-logind[728]: Watching system buttons on /dev/input/event7 (LiteOn Lenovo Calliope USB Keyboard)
Jul 19 15:01:01 nosleep kernel: usb 2-2.1: New USB device found, idVendor=2109, idProduct=0813, bcdDevice=90.11
Jul 19 15:01:01 nosleep kernel: usb 2-2.1: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Jul 19 15:01:01 nosleep kernel: usb 2-2.1: Product: USB3.0 Hub
Jul 19 15:01:01 nosleep kernel: usb 2-2.1: Manufacturer: VIA Labs, Inc.
Jul 19 15:01:01 nosleep kernel: hub 2-2.1:1.0: USB hub found
Jul 19 15:01:01 nosleep kernel: hub 2-2.1:1.0: 4 ports detected
Jul 19 15:01:01 nosleep kernel: usb 1-2.1.1: new high-speed USB device number 18 using xhci_hcd
Jul 19 15:01:01 nosleep kernel: usb 1-2.1.1: New USB device found, idVendor=045e, idProduct=0840, bcdDevice= 2.15
Jul 19 15:01:01 nosleep kernel: usb 1-2.1.1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jul 19 15:01:01 nosleep kernel: usb 1-2.1.1: Product: Microsoft Modern Webcam
Jul 19 15:01:01 nosleep kernel: usb 1-2.1.1: Manufacturer: Microsoft
Jul 19 15:01:01 nosleep kernel: usb 1-2.1.1: SerialNumber: 0C33HTC213001N0
Jul 19 15:01:01 nosleep kernel: usb 1-2.1.1: Found UVC 1.00 device Microsoft Modern Webcam (045e:0840)
Jul 19 15:01:01 nosleep kernel: input: Microsoft Modern Webcam as /devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.1/1-2.1.1/1-2.1.1:1.0/input/input32
Jul 19 15:01:01 nosleep kernel: hid-generic 0003:045E:0840.000B: hiddev96,hidraw2: USB HID v1.11 Device [Microsoft Microsoft Modern Webcam] on usb-0000:00:14.0-2.1.1/input2
Jul 19 15:01:01 nosleep kernel: usb 1-2.4: new low-speed USB device number 19 using xhci_hcd
Jul 19 15:01:02 nosleep kernel: usb 1-2.4: New USB device found, idVendor=046d, idProduct=c063, bcdDevice=57.00
Jul 19 15:01:02 nosleep kernel: usb 1-2.4: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Jul 19 15:01:02 nosleep kernel: usb 1-2.4: Product: DELL USB Laser Mouse
Jul 19 15:01:02 nosleep kernel: usb 1-2.4: Manufacturer: DELL
Jul 19 15:01:02 nosleep kernel: input: DELL DELL USB Laser Mouse as /devices/pci0000:00/0000:00:14.0/usb1/1-2/1-2.4/1-2.4:1.0/0003:046D:C063.000C/input/input33
Jul 19 15:01:02 nosleep kernel: hid-generic 0003:046D:C063.000C: input,hidraw3: USB HID v1.10 Mouse [DELL DELL USB Laser Mouse] on usb-0000:00:14.0-2.4/input0
Jul 19 15:01:02 nosleep kernel: usb 2-2.2: new SuperSpeed USB device number 11 using xhci_hcd
Jul 19 15:01:02 nosleep kernel: usb 2-2.2: New USB device found, idVendor=17e9, idProduct=6000, bcdDevice=31.97
Jul 19 15:01:02 nosleep kernel: usb 2-2.2: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jul 19 15:01:02 nosleep kernel: usb 2-2.2: Product: USB3.0 5K Graphic Docking
Jul 19 15:01:02 nosleep kernel: usb 2-2.2: Manufacturer: DisplayLink
Jul 19 15:01:02 nosleep kernel: usb 2-2.2: SerialNumber: 4310338361353
Jul 19 15:01:02 nosleep kernel: usb 2-2.2: Warning! Unlikely big volume range (=767), cval->res is probably wrong.
Jul 19 15:01:02 nosleep kernel: usb 2-2.2: [4] FU [Mic Capture Volume] ch = 2, val = -4592/7680/16
Jul 19 15:01:02 nosleep kernel: usb 2-2.2: Warning! Unlikely big volume range (=672), cval->res is probably wrong.
Jul 19 15:01:02 nosleep kernel: usb 2-2.2: [7] FU [USB Audio Playback Volume] ch = 6, val = -10752/0/16
Jul 19 15:01:02 nosleep kernel: cdc_ncm 2-2.2:1.5: MAC-Address: 80:3f:5d:14:24:4d
Jul 19 15:01:02 nosleep kernel: cdc_ncm 2-2.2:1.5: setting rx_max = 16384
Jul 19 15:01:02 nosleep kernel: cdc_ncm 2-2.2:1.5: setting tx_max = 16384
Jul 19 15:01:02 nosleep kernel: cdc_ncm 2-2.2:1.5 eth0: register 'cdc_ncm' at usb-0000:00:14.0-2.2, CDC NCM, 80:3f:5d:14:24:4d
Jul 19 15:01:02 nosleep systemd-udevd[5056]: Using default interface naming scheme 'v250'.
Jul 19 15:01:02 nosleep kernel: cdc_ncm 2-2.2:1.5 enp0s20f0u2u2i5: renamed from eth0
Jul 19 15:01:02 nosleep systemd-udevd[5055]: Using default interface naming scheme 'v250'.
Jul 19 15:01:02 nosleep dhcpcd[673]: enp0s20f0u2u2i5: waiting for carrier
Jul 19 15:01:02 nosleep dhcpcd[673]: enp0s20f0u2u2i5: waiting for carrier
```

```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/01bkry44wndk7m5d1bi3gyfmc3izs9lz-bash-interactive-5.1-p16-dev
copying path '/nix/store/01bkry44wndk7m5d1bi3gyfmc3izs9lz-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12, NixOS, 22.11 (Raccoon), 22.11pre392563.2e3f6efdeda`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(brandon): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182048
