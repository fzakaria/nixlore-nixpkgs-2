From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Tue, 15 Sep 2020 15:11:39 +0000
Message-ID: <98030.r488765959@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#pullrequestreview-488765959
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested example `audio_module_playing`. A fatal `SIGSEGV` aside, `strace` shows attempts to open `libpulse` and `libasound`, though these aren't declared dependencies of either the raylib ELF library nor the compiled binary. This will need abit more wrapping / ELF wrangling to work.

![grafik](https://user-images.githubusercontent.com/23431373/93228634-ff9dfe00-f775-11ea-9f35-822b78c350b2.png)

Additionally the pkgconfig file in `lib/pkgconfig/raylib.pc` has broken paths and will need some more attention as well.

```pc
prefix=/nix/store/kxlh5s1p5ld9bxk22wrl1zpglx493apw-raylib-3.0.0
exec_prefix=${prefix}
libdir=${exec_prefix}//nix/store/kxlh5s1p5ld9bxk22wrl1zpglx493apw-raylib-3.0.0/lib
includedir=${prefix}//nix/store/kxlh5s1p5ld9bxk22wrl1zpglx493apw-raylib-3.0.0/include
```
