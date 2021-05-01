From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove thin provisioning tools dependency from lvm2
Date: Sat, 01 May 2021 14:56:11 +0000
Message-ID: <121389.c830645239@nixpkgs.nixlore.dev>
In-Reply-To: <121389@nixpkgs.nixlore.dev>
References: <121389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121389#issuecomment-830645239
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121389` at 5e7c66ca run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  736 packages marked as broken and skipped:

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

  1 package failed to build:

- tsm-client <https://gist.github.com/4b1dafb1a12887075db9bf68d9d11edf>

  8401 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- OVMF-CSM
- ...

  42 packages built successfully:

- SDL
- SDL2
- SDL2_image
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- at-spi2-atk
- at-spi2-core
- avahi
- cryptsetup
- cups
- dbus
- dbus-glib
- dconf (gnome3.dconf ,xfce.dconf)
- dmraid
- dnsmasq
- ffmpeg (ffmpeg_4)
- gtk3 (gnome3.gtk ,gtk3-x11)
- libgudev (gnome3.libgudev)
- libsecret (gnome3.libsecret)
- tracker (gnome3.tracker)
- libatasmart
- libdbusmenu-gtk3
- libinput
- libjack2
- libmbim
- libpulseaudio (libpulseaudio-vanilla)
- libwacom
- lvm2
- lvm2_dmeventd
- mdadm (mdadm4)
- media-player-info
- mount (unixtools.mount)
- openconnect (openconnect_gnutls)
- pmutils
- postgresql (postgresql_11)
- procps
- python38Packages.dbus-python
- python38Packages.pyudev
- stoken
- udev (systemd)
- umount (unixtools.umount)
- util-linux (util-linuxCurses)
- wrapGAppsNoGuiHook

  6 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/lvm2/default.nix:125:5:
```
    |
125 |     license = with licenses; [ gpl2 bsd2 lgpl21 ];
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/lvm2/default.nix:125:5:
```
    |
125 |     license = with licenses; [ gpl2 bsd2 lgpl21 ];
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/lvm2/default.nix:72:5:
```
   |
72 |     (fetchpatch {
   |     ^
```
- warning: unused-argument

Unused argument: `util-linux`.
Near pkgs/os-specific/linux/lvm2/default.nix:5:3:
```
  |
5 | , util-linux
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/lvm2/default.nix:82:5:
```
   |
82 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/os-specific/linux/lvm2/default.nix:77:5:
```
   |
77 |     (fetchpatch {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
