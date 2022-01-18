From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix MTP support on KDE Plasma and Dolphin
Date: Tue, 18 Jan 2022 18:57:08 +0000
Message-ID: <155405.c1015727458@nixpkgs.nixlore.dev>
In-Reply-To: <155405@nixpkgs.nixlore.dev>
References: <155405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155405#issuecomment-1015727458
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Works for me. Thanks~

See update

To test: i added the following overlay

```
pself: psuper: 
let
  libsForQt5Overlay = libsForQt5: libsForQt5.overrideScope' (lself: lsuper: 
    let
      kdeGear = lsuper.kdeGear.overrideScope' (self: super: {
        kio-extras = super.kio-extras.overrideAttrs (old: {
          postInstall = ''
            ${old.postInstall or ""}
            sed 's,Exec=.*,Exec=${lsuper.kio}/libexec/kf5/kiod5,' "$out/share/dbus-1/services/org.kde.kmtpd5.service"
          '';
        });
      });
    in (kdeGear // { 
      inherit kdeGear;
      kdeApplications = kdeGear;
    })
  );
in {
  # wasnt too sure which to apply it to, so I applied it to both
  libsForQt5 = libsForQt5Overlay psuper.libsForQt5;
  plasma5Packages = libsForQt5Overlay psuper.plasma5Packages;
}
# is there a simpler way to apply an overlay to qt5packages?
```
and manually added `services.udev.packages = [ pkgs.libmtp.out ];` to my system configuration.
Then ran nixos-rebuild switch and upon plugging in my phone, it just worked™

NOTE: I didnt test the configuration just before applying this change, but I always remember my phone just not being detected by plasma.

Update (just after typing this): I overreacted and mistook my home directory for my phone. Dolphin reports the following: `The file or folder udi=/org/kde/solid/udev/sys/devices/pci0000:00/0000:00:14.0/usb1/1-10 does not exist.` and the journal has the following messages

```
Jan 18 15:04:36 JOSHUA-PC kernel: usb 1-10: new high-speed USB device number 7 using xhci_hcd
Jan 18 15:04:36 JOSHUA-PC kernel: usb 1-10: New USB device found, idVendor=2717, idProduct=ff08, bcdDevice= 4.04
Jan 18 15:04:36 JOSHUA-PC kernel: usb 1-10: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jan 18 15:04:36 JOSHUA-PC kernel: usb 1-10: Product: SDM636-MTP _SN:16863311
Jan 18 15:04:36 JOSHUA-PC kernel: usb 1-10: Manufacturer: Xiaomi
Jan 18 15:04:36 JOSHUA-PC kernel: usb 1-10: SerialNumber: 5a82c4d4
Jan 18 15:04:36 JOSHUA-PC mtp-probe[97900]: checking bus 1, device 7: "/sys/devices/pci0000:00/0000:00:14.0/usb1/1-10"
Jan 18 15:04:36 JOSHUA-PC mtp-probe[97900]: bus: 1, device: 7 was not an MTP device
Jan 18 15:04:36 JOSHUA-PC mtp-probe[97912]: checking bus 1, device 7: "/sys/devices/pci0000:00/0000:00:14.0/usb1/1-10"
Jan 18 15:04:36 JOSHUA-PC mtp-probe[97912]: bus: 1, device: 7 was not an MTP device
Jan 18 15:04:39 JOSHUA-PC kernel: usb 1-10: USB disconnect, device number 7
Jan 18 15:04:39 JOSHUA-PC kernel: usb 1-10: new high-speed USB device number 8 using xhci_hcd
Jan 18 15:04:39 JOSHUA-PC kernel: usb 1-10: New USB device found, idVendor=2717, idProduct=ff48, bcdDevice= 4.04
Jan 18 15:04:39 JOSHUA-PC kernel: usb 1-10: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jan 18 15:04:39 JOSHUA-PC kernel: usb 1-10: Product: SDM636-MTP _SN:16863311
Jan 18 15:04:39 JOSHUA-PC kernel: usb 1-10: Manufacturer: Xiaomi
Jan 18 15:04:39 JOSHUA-PC kernel: usb 1-10: SerialNumber: 5a82c4d4
Jan 18 15:04:39 JOSHUA-PC xsession[1705]: file:///nix/store/f8h9fjaxwdmibnfcwa59281pilp3vls3-plasma-framework-5.89.0-bin/lib/qt-5.15.3/qml/org/kde/plasma/extras/ExpandableListItem.qm>
Jan 18 15:04:41 JOSHUA-PC wpa_supplicant[1402]: wlp0s20f0u5: Reject scan trigger since one is already pending
Jan 18 15:04:41 JOSHUA-PC xsession[1705]: DeviceServiceAction::execute:  "/org/kde/solid/udev/sys/devices/pci0000:00/0000:00:14.0/usb1/1-10"  is not a StorageAccess device
Jan 18 15:04:41 JOSHUA-PC systemd[1600]: Started kde-open5.
Jan 18 15:04:41 JOSHUA-PC systemd[1600]: Started Dolphin - File Manager.
Jan 18 15:04:41 JOSHUA-PC xsession[1677]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 52428, resource id: 171966469, major code: 18 (ChangeProperty), minor code: 0
Jan 18 15:04:41 JOSHUA-PC xsession[1677]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 52433, resource id: 171966470, major code: 18 (ChangeProperty), minor code: 0
Jan 18 15:04:41 JOSHUA-PC xsession[1677]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 52437, resource id: 171966471, major code: 18 (ChangeProperty), minor code: 0
Jan 18 15:04:42 JOSHUA-PC dbus-daemon[1633]: [session uid=1000 pid=1633] Activating service name='org.kde.kmtpd5' requested by ':1.135' (uid=1000 pid=97968 comm="/nix/store/s5lbqxxis>
Jan 18 15:04:42 JOSHUA-PC dbus-daemon[1633]: [session uid=1000 pid=1633] Activated service 'org.kde.kmtpd5' failed: Failed to execute program org.kde.kmtpd5: No such file or directory
Jan 18 15:04:45 JOSHUA-PC xsession[97936]: kf.kio.core: "The file or folder udi=/org/kde/solid/udev/sys/devices/pci0000:00/0000:00:14.0/usb1/1-10 does not exist."
Jan 18 15:04:48 JOSHUA-PC xsession[1677]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 58045, resource id: 169869372, major code: 18 (ChangeProperty), minor code: 0
Jan 18 15:04:48 JOSHUA-PC systemd[1600]: app-org.kde.dolphin-b3109172421d4cff8f132e7de7a4730c.scope: Consumed 1.964s CPU time.
Jan 18 15:05:00 JOSHUA-PC xsession[2920]: Check: "Tue Jan 18 15:04:01 2022"  - "Tue Jan 18 15:05:00 2022"
Jan 18 15:05:01 JOSHUA-PC xsession[97936]: kf.kio.core: "Redmi Note 6 Pro is not connected"
Jan 18 15:05:04 JOSHUA-PC xsession[97936]: kf.kio.core: "The file or folder udi=/org/kde/solid/udev/sys/devices/pci0000:00/0000:00:14.0/usb1/1-10 does not exist."
Jan 18 15:05:11 JOSHUA-PC wpa_supplicant[1402]: wlp0s20f0u5: Reject scan trigger since one is already pending
Jan 18 15:05:12 JOSHUA-PC xsession[4185]: ###!!! [Parent][RunMessage] Error: Channel closing: too late to send/recv, messages will be lost

```
