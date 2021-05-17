From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: Fix python bindings
Date: Mon, 17 May 2021 10:17:15 +0000
Message-ID: <123342.c842203804@nixpkgs.nixlore.dev>
In-Reply-To: <123342@nixpkgs.nixlore.dev>
References: <123342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123342#issuecomment-842203804
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123342` at ce801ab7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  891 packages marked as broken and skipped:

- OVMF-CSM
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- ams-lv2
- amuleDaemon
- aqemu
- ...

  15725 packages skipped due to time constraints:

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

  7 packages built successfully:

- audit
- cryptsetup
- libfido2
- libusb1
- lvm2
- openssh
- systemdMinimal

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/audit/default.nix:74:5:
```
   |
74 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/audit/default.nix:76:5:
```
   |
76 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 123342` at ce801ab7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  806 packages marked as broken and skipped:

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

  2 packages failed to build:

- linuxPackages_4_4.amdgpu-pro <https://gist.github.com/275ac0363bfddae669e3075171000e4f>
- linuxPackages_xanmod.amdgpu-pro <https://gist.github.com/34dc49a4059914db255cb7fbbb6aaf77>

  17487 packages skipped due to time constraints:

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

  25 packages built successfully:

- at-spi2-atk
- at-spi2-core
- audit
- avahi
- cryptsetup
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- libgudev (gnome.libgudev)
- tracker (gnome.tracker)
- libfido2
- libinput
- libseat
- libudev0-shim
- libusb1
- libwacom
- lvm2
- media-player-info
- openssh
- presage
- python38Packages.pyudev
- udev (systemd)
- systemdMinimal
- wrapGAppsNoGuiHook

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/audit/default.nix:74:5:
```
   |
74 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/audit/default.nix:76:5:
```
   |
76 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
