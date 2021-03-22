From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libftdi1: 1.4 -> 1.5
Date: Mon, 22 Mar 2021 19:16:36 +0000
Message-ID: <117242.c804328371@nixpkgs.nixlore.dev>
In-Reply-To: <117242@nixpkgs.nixlore.dev>
References: <117242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117242#issuecomment-804328371
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117242` at a877d65d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages skipped due to time constraints:

- dvdstyler
- glasgow (python38Packages.glasgow)
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.inputstream-adaptive
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.netflix
- kodiPackages.pvr-hdhomerun
- ...

  38 packages built successfully:

- arachne-pnr
- audacious (audaciousQt5)
- avrdude
- avrdudess
- blackmagic
- cadence
- collectd
- collectd-data
- fbida
- fgallery
- flashrom
- fujprog
- geeqie
- gjay
- icestorm
- indi-3rdparty
- indi-full
- ino
- libftdi1
- libsigrok
- libsigrok-0-3-0
- libsigrokdecode
- lirc (python38Packages.lirc)
- openfpgaloader
- openocd
- paprefs
- phd2
- pulseaudio-hsphfpd
- pulseaudio-modules-bt
- pulseaudioFull
- pulseview
- python38Packages.pylibftdi
- python39Packages.lirc
- python39Packages.pylibftdi
- sd-mux-ctrl
- sigrok-cli
- urjtag
- xineUI

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libftdi/1.x.nix:35:3:
```
   |
35 |   buildInputs = [ libconfuse ]
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/misc/blackmagic/default.nix:52:3:
```
   |
52 |   buildPhase = "${stdenv.shell} ${./helper.sh}";
   |   ^
```
