From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmtp 1.1.19 upgrade breaks GVFS mounting (MTP, Android Devices, etc)
Date: Sun, 06 Feb 2022 15:42:50 +0000
Message-ID: <145824.c1030858069@nixpkgs.nixlore.dev>
In-Reply-To: <145824@nixpkgs.nixlore.dev>
References: <145824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145824#issuecomment-1030858069
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I think I have the same issue on NixOS 21.11. Running KDE Plasma, device is LG V20, works on Wind-ws.

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.96, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-21.11.335795.88dcc4ff3ba, unstable-22.05pre334855.29d1f6e1f62"`
 - channels(cirno): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

lsusb
```
Bus 002 Device 002: ID 05e3:0626 Genesys Logic, Inc. USB3.1 Hub
Bus 002 Device 001: ID 1d6b:0003 Linux Foundation 3.0 root hub
Bus 001 Device 005: ID 8087:0a2a Intel Corp. Bluetooth wireless interface
Bus 001 Device 003: ID 5986:0670 Acer, Inc Lenovo EasyCamera
Bus 001 Device 013: ID 1004:62ce LG Electronics, Inc. LGE Android Phone   <---- this
Bus 001 Device 007: ID 0763:4005 M-Audio Keystation 49
Bus 001 Device 006: ID 413c:2113 Dell Computer Corp. KB216 Wired Keyboard
Bus 001 Device 004: ID 046d:c050 Logitech, Inc. RX 250 Optical Mouse
Bus 001 Device 002: ID 05e3:0610 Genesys Logic, Inc. Hub
Bus 001 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
```
mtp-detect (I'm using KDE Plasma)
```
libmtp version: 1.1.19

Listing raw device(s)
Device 0 (VID=1004 and PID=62ce) is a LG Electronics Inc. LG G5 Phone.
   Found 1 device(s):
   LG Electronics Inc.: LG G5 Phone (1004:62ce) @ bus 1, dev 13
Attempting to connect device(s)
libusb_claim_interface() reports device is busy, likely in use by GVFS or KDE MTP device handling alreadyLIBMTP PANIC: Unable to initialize device
Unable to open raw device 0
OK.
```
journalctl -xe
```
░░ A start job for unit UNIT has finished successfully.
░░
░░ The job identifier is 125.
Feb 06 16:35:41 berlin kernel: usb 1-3: new high-speed USB device number 8 using xhci_hcd
Feb 06 16:35:41 berlin kernel: usb 1-3: New USB device found, idVendor=1004, idProduct=62ce, bcdDev>
Feb 06 16:35:41 berlin kernel: usb 1-3: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Feb 06 16:35:41 berlin kernel: usb 1-3: Product: LGE Android Phone
Feb 06 16:35:41 berlin kernel: usb 1-3: Manufacturer: LG Electronics Inc.
Feb 06 16:35:41 berlin kernel: usb 1-3: SerialNumber: LGUS🫑🫑🫑🫑🫑🫑🫑🫑🫑🫑
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 2 (BadValue), sequenc>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequ>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequ>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 2 (BadValue), sequenc>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequ>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequ>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 2 (BadValue), sequenc>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequ>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequ>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 2 (BadValue), sequenc>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequ>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequ>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 2 (BadValue), sequenc>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequ>
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequ>
Feb 06 16:35:43 berlin kernel: usb 1-3: USB disconnect, device number 8
Feb 06 16:35:43 berlin org.kde.kmtpd5[1844]: ERROR: Could not close session!
Feb 06 16:35:43 berlin org.kde.kmtpd5[1844]: inep: usb_get_endpoint_status(): No such device
Feb 06 16:35:43 berlin org.kde.kmtpd5[1844]: outep: usb_get_endpoint_status(): No such device
Feb 06 16:35:44 berlin kernel: usb 1-3: new high-speed USB device number 9 using xhci_hcd
Feb 06 16:35:44 berlin kernel: usb 1-3: New USB device found, idVendor=1004, idProduct=62ce, bcdDev>
Feb 06 16:35:44 berlin kernel: usb 1-3: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Feb 06 16:35:44 berlin kernel: usb 1-3: Product: LGE Android Phone
Feb 06 16:35:44 berlin kernel: usb 1-3: Manufacturer: LG Electronics Inc.
Feb 06 16:35:44 berlin kernel: usb 1-3: SerialNumber: LGUS🫑🫑🫑🫑🫑🫑🫑🫑🫑🫑
lines 2241-2274/2274 (END)
░░ A start job for unit UNIT has finished successfully.
░░
░░ The job identifier is 125.
Feb 06 16:35:41 berlin kernel: usb 1-3: new high-speed USB device number 8 using xhci_hcd
Feb 06 16:35:41 berlin kernel: usb 1-3: New USB device found, idVendor=1004, idProduct=62ce, bcdDevice= 3.18
Feb 06 16:35:41 berlin kernel: usb 1-3: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Feb 06 16:35:41 berlin kernel: usb 1-3: Product: LGE Android Phone
Feb 06 16:35:41 berlin kernel: usb 1-3: Manufacturer: LG Electronics Inc.
Feb 06 16:35:41 berlin kernel: usb 1-3: SerialNumber: LGUS996270e5d
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 2 (BadValue), sequence: 4351, resource id: 0, major code: 53 (CreatePixmap), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 4352, resource id: 33554621, major code: 55 (CreateGC), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 4353, resource id: 33554621, major code: 72 (PutImage), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 2 (BadValue), sequence: 4354, resource id: 0, major code: 53 (CreatePixmap), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 4355, resource id: 33554623, major code: 55 (CreateGC), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 4356, resource id: 33554623, major code: 72 (PutImage), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 2 (BadValue), sequence: 4357, resource id: 0, major code: 53 (CreatePixmap), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 4358, resource id: 33554625, major code: 55 (CreateGC), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 4359, resource id: 33554625, major code: 72 (PutImage), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 2 (BadValue), sequence: 4360, resource id: 0, major code: 53 (CreatePixmap), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 4361, resource id: 33554627, major code: 55 (CreateGC), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 4362, resource id: 33554627, major code: 72 (PutImage), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 2 (BadValue), sequence: 4363, resource id: 0, major code: 53 (CreatePixmap), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 4364, resource id: 33554629, major code: 55 (CreateGC), minor code: 0
Feb 06 16:35:42 berlin xsession[1571]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 4365, resource id: 33554629, major code: 72 (PutImage), minor code: 0
Feb 06 16:35:43 berlin kernel: usb 1-3: USB disconnect, device number 8
Feb 06 16:35:43 berlin org.kde.kmtpd5[1844]: ERROR: Could not close session!
Feb 06 16:35:43 berlin org.kde.kmtpd5[1844]: inep: usb_get_endpoint_status(): No such device
Feb 06 16:35:43 berlin org.kde.kmtpd5[1844]: outep: usb_get_endpoint_status(): No such device
Feb 06 16:35:44 berlin kernel: usb 1-3: new high-speed USB device number 9 using xhci_hcd
Feb 06 16:35:44 berlin kernel: usb 1-3: New USB device found, idVendor=1004, idProduct=62ce, bcdDevice= 3.18
Feb 06 16:35:44 berlin kernel: usb 1-3: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Feb 06 16:35:44 berlin kernel: usb 1-3: Product: LGE Android Phone
Feb 06 16:35:44 berlin kernel: usb 1-3: Manufacturer: LG Electronics Inc.
Feb 06 16:35:44 berlin kernel: usb 1-3: SerialNumber: LGUS🫑🫑🫑🫑🫑🫑🫑🫑🫑🫑
```
Edit: Wait, I managed to get it working... It's super buggy though to start the transfer (and it stopped midway..), maybe it's more of a KDE issue. Sorry for bothering if so
![image](https://user-images.githubusercontent.com/73712874/152689003-37296e7a-edd6-4eae-864d-ddffa3ad15a9.png)
