From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libselinux: fix build with musl
Date: Wed, 14 Apr 2021 23:10:33 +0000
Message-ID: <119472.c819907600@nixpkgs.nixlore.dev>
In-Reply-To: <119472@nixpkgs.nixlore.dev>
References: <119472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119472#issuecomment-819907600
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119472` at 118a3a29 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  845 packages marked as broken and skipped:

- OVMF-CSM
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ams-lv2
- amuleDaemon
- ...

  9487 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OVMF
- OVMF-secureBoot
- ...

  27 packages built successfully:

- avahi
- cups
- dbus
- dbus-glib
- dconf (gnome3.dconf ,xfce.dconf)
- desktop-file-utils
- fontconfig
- fontforge (fontforge-fonttools ,python38Packages.fontforge)
- gd
- glib (gnome2.glib ,gnome3.glib)
- vala (gnome3.vala ,vala_0_48)
- gnomeExtensions.tilingnome
- gts
- libudev0-shim
- libva-minimal
- media-player-info
- pcsclite
- python38Packages.libselinux
- python38Packages.pyudev
- python39Packages.libselinux
- shared-mime-info
- spideroak
- udev (systemd)
- wayland
- wayland-protocols
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

--------

Result of `nixpkgs-review pr 119472` at 07b190c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  753 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  11390 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- ...

  33 packages built successfully:

- avahi
- cups
- dbus
- dbus-glib
- dconf (gnome3.dconf ,xfce.dconf)
- dejavu_fonts
- desktop-file-utils
- fontconfig
- fontforge (fontforge-fonttools ,python38Packages.fontforge)
- gd
- glib (gnome2.glib ,gnome3.glib)
- gnome2.libIDL
- vala (gnome3.vala ,vala_0_48)
- gnomeExtensions.clock-override
- gnomeExtensions.dynamic-panel-transparency
- gnomeExtensions.topicons-plus
- gnomeExtensions.workspace-matrix
- gts
- libudev0-shim
- libva-minimal
- media-player-info
- perl532Packages.X11Protocol
- python38Packages.libselinux
- python38Packages.pyudev
- python39Packages.libselinux
- shared-mime-info
- spideroak
- udev (systemd)
- wayland
- wayland-protocols
- wrapGAppsNoGuiHook
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libXft

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/libsepol/default.nix:37:5:
```
   |
37 |     license = lib.licenses.gpl2;
   |     ^
```
