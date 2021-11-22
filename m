From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add missing libretro cores
Date: Mon, 22 Nov 2021 23:25:43 +0000
Message-ID: <146958.c976003793@nixpkgs.nixlore.dev>
In-Reply-To: <146958@nixpkgs.nixlore.dev>
References: <146958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146958#issuecomment-976003793
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an explanation on why I am adding those specific cores:

- SwanStation: fork of DuckStation, that is probably one of the most interesting PSX emulators right now. It has features like upscalling, PXGP, widescreen, etc., while being reasonable fast and accurate (not its main focus).
- bsnes: the best and most update fork of Near contributions to the SNES community. Probably the recommended emulator if you don't want improvements.
- bsnes-hd: this is fun, running SNES games in high definition and widescreen. Doesn't work in all cases, but where it does it looks beautiful.
- bsnes-mercury-{balanced,accuracy}: this is the only available fork of bsnes that still has the old, more performant, balanced and accuracy cores, so it seems a waste to not enable them. Should be useful for less powerful hardware (`aarch64-linux` maybe?).
- mesen-s: another accuracy-focused SNES emulator that also supports GB/GBC. Have some interesting features like overclock, so maybe worth it in some cases (bsnes is still recommended if you don't care about improvements).
- melonds: seems fair, there isn't many Nintendo DS emulators in RetroArch and this one seems very competent.

Some cores that I don't think it is worth the addition so I didn't package them:
- higan-snes: the higan fork of libretro is out-of-date, higan itself was kinda abandoned since it was (eventually) replaced by ares. So doesn't seem worth to have, bsnes is newer and better.
- bsnes C++98: an older version of bsnes that only makes sense on very odd targets that don't have a working C++11 compiler.

There are also cores for more obscure targets that I don't care, however we can always add it later if someone is interested.

Edit: some more:
- blastem: seems to claim to be one of the most accurate emulators for Mega Drive/Genesis, and also fast.
- pcsx2: I wanted to include it, however I couldn't get it to compile correctly for libretro (it does compile, however it doesn't generate an artefact).
