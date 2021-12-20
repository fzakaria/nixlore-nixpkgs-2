From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android MTP issue in KDE: org.kde.kmtpd5: No such file or directory
Date: Mon, 20 Dec 2021 08:55:08 +0000
Message-ID: <151397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151397
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As reported [here](https://discourse.nixos.org/t/android-file-transfert-mtp-support-has-always-been-half-broken-in-kde/16694), when I try to open my phone in Dolphin KDE, I get an error:
```
The file or the folder udi=/org/kde/solid/udev/sys/devices/pci0000:00/0000:00:14.0/usb1/1-4 does not exist.
```

If I run journalctl, I get a hint:
```
déc. 20 09:44:51 bestos dbus-daemon[6065]: [session uid=1000 pid=6065] Activated service 'org.kde.kmtpd5' failed: Failed to execute program org.kde.kmtpd5: No such file or directory
```

I'm thinking therefore that `kmtpd5` is maybe not packaged correctly. 

The full log being:
```
$ journalctl -f
déc. 20 09:44:50 bestos systemd[5577]: Started Dolphin - Gestionnaire de fichiers.
déc. 20 09:44:50 bestos xsession[13956]: kf.coreaddons: no metadata found in "/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/applications.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/desktop.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/applications.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/desktop.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/applications.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/run/current-system/sw/lib/qt-5.15.2/plugins/kf5/kio/desktop.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/applications.so'"
déc. 20 09:44:51 bestos xsession[13956]: kf.coreaddons: no metadata found in "/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so" "Failed to extract plugin meta data from '/nix/store/8b9xb90nzyi79fv2h70amkql6xyqidh2-plasma-workspace-5.22.5/lib/qt-5.15.2/plugins/kf5/kio/desktop.so'"
déc. 20 09:44:51 bestos xsession[6780]: qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 49375, resource id: 18937211, major code: 3 (GetWindowAttributes), minor code: 0
déc. 20 09:44:51 bestos xsession[6780]: qt.qpa.xcb: QXcbConnection: XCB error: 9 (BadDrawable), sequence: 49376, resource id: 18937211, major code: 14 (GetGeometry), minor code: 0
déc. 20 09:44:51 bestos dbus-daemon[6065]: [session uid=1000 pid=6065] Activating service name='org.kde.kmtpd5' requested by ':1.59' (uid=1000 pid=14074 comm="mtp.so [kdeinit5] mtp local:/run/user/1000/klaunch" label="kernel")
déc. 20 09:44:51 bestos dbus-daemon[6065]: [session uid=1000 pid=6065] Activated service 'org.kde.kmtpd5' failed: Failed to execute program org.kde.kmtpd5: No such file or directory
```

(I'm also not sure what is this `Failed to extract plugin meta data`, but it does not look super nice)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install KDE/Plasma
2. Plug an android phone
3. Open it in dolphin

### Notify maintainers
@NixOS/qt-kde 

### Potentially linked

It may be potentially linked with https://github.com/NixOS/nixpkgs/issues/145824 but there they mention about gvfs (I don't think I need gvfs for Dolphin to use mtp). So I created instead a separate issue.

### NixOs version

Running `a4bf4434570`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151397
