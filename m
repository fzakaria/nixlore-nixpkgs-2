From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MTP not working
Date: Thu, 11 Aug 2022 19:52:36 +0000
Message-ID: <186158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186158
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I connect my android device on KDE plasma, and try to open it on Dolphin or `android-file-transfer`, it fails with an error like:
```
No storage device found. Verify that your device is unlocked and that it supports MTP in its USB settings.
```
translated from:
```
Aucun périphérique de stockage trouvé. Vérifier que votre périphérique est déverrouillé et qu'il prend en charge MTP dans ses paramètres de connection USB.
```

On android-file-transfert my device is listed:
![image](https://user-images.githubusercontent.com/2164118/184180091-16b58b72-7eaf-4da1-9a31-5a0ead928ab0.png)
But when I try to connect to it I get an error:
![image](https://user-images.githubusercontent.com/2164118/184225529-5ecc78ee-151b-4a9e-b09f-e43161cbe6b3.png)

In both cases I authorize the device on my phone. I tried to run journalctl to get more information:
```
$ journalctl -f
août 11 18:04:36 bestos xsession[4753]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 41341, resource id: 157286411, major code: 18 (ChangeProperty), minor code: 0
août 11 18:04:50 bestos kernel: usb 1-4: new high-speed USB device number 23 using xhci_hcd
août 11 18:04:50 bestos kernel: usb 1-4: New USB device found, idVendor=04e8, idProduct=6860, bcdDevice= 4.00
août 11 18:04:50 bestos kernel: usb 1-4: New USB device strings: Mfr=1, Product=2, SerialNumber=3
août 11 18:04:50 bestos kernel: usb 1-4: Product: SAMSUNG_Android
août 11 18:04:50 bestos kernel: usb 1-4: Manufacturer: SAMSUNG
août 11 18:04:50 bestos kernel: usb 1-4: SerialNumber: R58N7214XCT
août 11 18:04:51 bestos xsession[4891]: file:///nix/store/vclbrcmm3w46y39ra8q5mfx73bhplwih-plasma-framework-5.92.0-bin/lib/qt-5.15.3/qml/org/kde/plasma/extras/ExpandableListItem.qml:300: TypeError: Cannot read property 'enabled' of null
août 11 18:04:51 bestos xsession[4891]: QQmlExpression: Expression file:///nix/store/akkxg3yqjrk9by4aijh4gbi7kp3glvmi-plasma-workspace-5.24.4/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/ExpandedRepresentation.qml:123:21 depends on non-NOTIFYable properties:
août 11 18:04:51 bestos xsession[4891]:     QAction::priority
août 11 18:04:51 bestos xsession[4891]:     QAction::priority
août 11 18:04:51 bestos xsession[4891]:     QAction::priority
août 11 18:04:51 bestos xsession[4891]:     QAction::priority
août 11 18:04:51 bestos xsession[4891]:     QAction::priority
août 11 18:04:51 bestos xsession[4891]:     QAction::priority
août 11 18:04:51 bestos xsession[4891]:     QAction::priority
août 11 18:04:51 bestos xsession[4891]:     QAction::priority
août 11 18:04:51 bestos xsession[4891]: file:///nix/store/vclbrcmm3w46y39ra8q5mfx73bhplwih-plasma-framework-5.92.0-bin/lib/qt-5.15.3/qml/org/kde/plasma/extras/ExpandableListItem.qml:300: TypeError: Cannot read property 'enabled' of null
août 11 18:04:54 bestos kernel: usb 1-4: USB disconnect, device number 23
août 11 18:04:54 bestos org.kde.kmtpd5[58883]: ERROR: Could not close session!
août 11 18:04:54 bestos org.kde.kmtpd5[58883]: inep: usb_get_endpoint_status(): No such device
août 11 18:04:54 bestos org.kde.kmtpd5[58883]: outep: usb_get_endpoint_status(): No such device
août 11 18:04:54 bestos xsession[4891]: file:///nix/store/vclbrcmm3w46y39ra8q5mfx73bhplwih-plasma-framework-5.92.0-bin/lib/qt-5.15.3/qml/org/kde/plasma/extras/ExpandableListItem.qml:300: TypeError: Cannot read property 'enabled' of null
août 11 18:04:54 bestos kernel: usb 1-4: new high-speed USB device number 24 using xhci_hcd
août 11 18:04:54 bestos kernel: usb 1-4: New USB device found, idVendor=04e8, idProduct=6860, bcdDevice= 4.00
août 11 18:04:54 bestos kernel: usb 1-4: New USB device strings: Mfr=1, Product=2, SerialNumber=3
août 11 18:04:54 bestos kernel: usb 1-4: Product: SAMSUNG_Android
août 11 18:04:54 bestos kernel: usb 1-4: Manufacturer: SAMSUNG
août 11 18:04:54 bestos kernel: usb 1-4: SerialNumber: R58N7214XCT
août 11 18:05:01 bestos xsession[4753]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 44625, resource id: 17296592, major code: 20 (GetProperty), minor code: 0
août 11 18:05:03 bestos dolphin[8311]: kf.kio.core: "Aucun périphérique de stockage trouvé. Vérifiez que votre périphérique est déverrouillé et qu'il prend en charge MTP dans ses paramètres de connexion USB."
août 11 18:05:13 bestos dolphin[8311]: kf.kio.core: "Aucun périphérique de stockage trouvé. Vérifiez que votre périphérique est déverrouillé et qu'il prend en charge MTP dans ses paramètres de connexion USB."
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. Connect an android phone to the computer with KDE Plasma installed
2. Try to access the phone via Dolphin

### Notify maintainers

Sorry I'm pinging random people involved in MTP as I'm not sure to know who is in charge @mmahut @xaverdh @matthewcroughan @nixinator @NixOS/qt-kde 

### Metadata

My system runs Nixos 1ffba9f2f68.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186158
