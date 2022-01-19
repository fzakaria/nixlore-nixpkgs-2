From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix MTP support on KDE Plasma and Dolphin
Date: Wed, 19 Jan 2022 10:53:51 +0000
Message-ID: <155405.c1016323080@nixpkgs.nixlore.dev>
In-Reply-To: <155405@nixpkgs.nixlore.dev>
References: <155405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155405#issuecomment-1016323080
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I am not sure if this is related to this however, simply clicking "mount and open" from the widget in the system tray navigates me to my home-directory (I assume its actually whatever behaviour occurs when you open dolphin with no arguments. Which in my case is my home-directory). In order to access the device I have to click the device in dolphin's sidepanel.

Log: 

```
Jan 19 06:56:00 JOSHUA-PC xsession[2654]: Check: "Wed Jan 19 06:55:01 2022"  - "Wed Jan 19 06:56:00 2022"
Jan 19 06:56:25 JOSHUA-PC kernel: usb 1-10: new high-speed USB device number 8 using xhci_hcd
Jan 19 06:56:25 JOSHUA-PC kernel: usb 1-10: New USB device found, idVendor=2717, idProduct=ff08, bcdDevice= 4.04
Jan 19 06:56:25 JOSHUA-PC kernel: usb 1-10: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jan 19 06:56:25 JOSHUA-PC kernel: usb 1-10: Product: SDM636-MTP _SN:16863311
Jan 19 06:56:25 JOSHUA-PC kernel: usb 1-10: Manufacturer: Xiaomi
Jan 19 06:56:25 JOSHUA-PC kernel: usb 1-10: SerialNumber: 5a82c4d4
Jan 19 06:56:25 JOSHUA-PC mtp-probe[5092]: checking bus 1, device 8: "/sys/devices/pci0000:00/0000:00:14.0/usb1/1-10"
Jan 19 06:56:25 JOSHUA-PC mtp-probe[5092]: bus: 1, device: 8 was not an MTP device
Jan 19 06:56:26 JOSHUA-PC mtp-probe[5105]: checking bus 1, device 8: "/sys/devices/pci0000:00/0000:00:14.0/usb1/1-10"
Jan 19 06:56:26 JOSHUA-PC mtp-probe[5105]: bus: 1, device: 8 was not an MTP device
Jan 19 06:56:33 JOSHUA-PC kernel: usb 1-10: USB disconnect, device number 8
Jan 19 06:56:33 JOSHUA-PC kernel: usb 1-10: new high-speed USB device number 9 using xhci_hcd
Jan 19 06:56:33 JOSHUA-PC kernel: usb 1-10: New USB device found, idVendor=2717, idProduct=ff48, bcdDevice= 4.04
Jan 19 06:56:33 JOSHUA-PC kernel: usb 1-10: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jan 19 06:56:33 JOSHUA-PC kernel: usb 1-10: Product: SDM636-MTP _SN:16863311
Jan 19 06:56:33 JOSHUA-PC kernel: usb 1-10: Manufacturer: Xiaomi
Jan 19 06:56:33 JOSHUA-PC kernel: usb 1-10: SerialNumber: 5a82c4d4
Jan 19 06:56:33 JOSHUA-PC xsession[1730]: file:///nix/store/f8h9fjaxwdmibnfcwa59281pilp3vls3-plasma-framework-5.89.0-bin/lib/qt-5.15.3/qml/org/kde/plasma/extras/ExpandableListItem.qml:300: TypeError: Cannot read property 'enabled' of null
Jan 19 06:56:40 JOSHUA-PC xsession[1730]: DeviceServiceAction::execute:  "/org/kde/solid/udev/sys/devices/pci0000:00/0000:00:14.0/usb1/1-10"  is not a StorageAccess device
Jan 19 06:56:40 JOSHUA-PC systemd[1629]: Started kde-open5.
Jan 19 06:56:40 JOSHUA-PC xsession[1706]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 6483, resource id: 132120581, major code: 18 (ChangeProperty), minor code: 0
Jan 19 06:56:40 JOSHUA-PC xsession[1706]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 6488, resource id: 132120582, major code: 18 (ChangeProperty), minor code: 0
Jan 19 06:56:40 JOSHUA-PC xsession[1706]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 6492, resource id: 132120583, major code: 18 (ChangeProperty), minor code: 0

```

I believe the important part happens at 06:56:40. Also, when I navigate to my phone from the devices side panel, the path of dolphin changes to precisely `mtp:udi=/org/kde/solid/udev/sys/devices/pci0000:00/0000:00:14.0/usb1/1-10/`
