From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarchBare: use ffmpeg instead of ffmpeg_3
Date: Tue, 18 May 2021 13:44:56 +0000
Message-ID: <123514.c843184654@nixpkgs.nixlore.dev>
In-Reply-To: <123514@nixpkgs.nixlore.dev>
References: <123514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123514#issuecomment-843184654
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123514` at 12dd95b0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  35 packages skipped due to time constraints:

- libretro.beetle-psx
- libretro.beetle-psx-hw
- libretro.beetle-saturn
- libretro.beetle-saturn-hw
- libretro.bsnes-mercury
- libretro.citra
- libretro.desmume
- libretro.desmume2015
- libretro.dolphin
- libretro.dosbox
- ...

  43 packages built successfully:

- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-snes
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.bluemsx
- libretro.eightyone
- libretro.fceumm
- libretro.fmsx
- libretro.freeintv
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gw
- libretro.handy
- libretro.meteor
- libretro.mgba
- libretro.neocd
- libretro.o2em
- libretro.opera
- libretro.pcsx_rearmed
- libretro.picodrive
- libretro.prboom
- libretro.prosystem
- libretro.quicknes
- libretro.sameboy
- libretro.smsplus-gx
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.tgbdual
- libretro.thepowdertoy
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.virtualjaguar
- libretro.yabause
- retroarch
- retroarchBare
- tests.trivial

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/emulators/retroarch/default.nix:38:3:
```
   |
38 |   buildInputs = [ ffmpeg freetype libxml2 libGLU libGL python3 SDL2 which ]
   |   ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/misc/emulators/retroarch/default.nix:17:3:
```
   |
17 | , fetchurl
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/misc/emulators/retroarch/default.nix:59:5:
```
   |
59 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 123514` at 12dd95b0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages skipped due to time constraints:

- libretro.beetle-psx-hw
- libretro.beetle-saturn
- libretro.citra
- libretro.dolphin
- libretro.fbalpha2012
- libretro.fbneo
- libretro.flycast
- libretro.mame
- libretro.mame2003
- libretro.mame2003-plus
- ...

  60 packages built successfully:

- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-saturn-hw
- libretro.beetle-snes
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.bluemsx
- libretro.bsnes-mercury
- libretro.desmume
- libretro.desmume2015
- libretro.dosbox
- libretro.eightyone
- libretro.fceumm
- libretro.fmsx
- libretro.freeintv
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame2000
- libretro.meteor
- libretro.mgba
- libretro.mupen64plus
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx_rearmed
- libretro.picodrive
- libretro.prboom
- libretro.prosystem
- libretro.quicknes
- libretro.sameboy
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.tgbdual
- libretro.thepowdertoy
- libretro.tic80
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.virtualjaguar
- libretro.yabause
- retroarch
- retroarchBare
