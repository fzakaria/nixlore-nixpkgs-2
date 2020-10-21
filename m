From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x265: build of v3.4 failing on aarch64
Date: Wed, 21 Oct 2020 21:17:56 +0000
Message-ID: <101288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101288
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

This derivation - which is needed by the `ffmpeg-full` I use - has started failing in `nixos-unstable`, likely since the version bump from 3.2 to 3.4.

**To Reproduce**

Using https://nixos.org/channels/nixos-unstable, `nix-build '<nixpkgs>' -A x265` fails on an `aarch64` machine, or at least my Raspberri Pi 4.

**Additional context**

The exact failure cause is a bit hard to identify. The last portion of the output is:
```
[ 33%] Building CXX object encoder/CMakeFiles/encoder.dir/encoder.cpp.o
/build/source/source/encoder/ratecontrol.cpp:2992:36: warning: '~' directive writing 1 byte into a region of size between 0 and 127 [-Wformat-overflow=]
 2992 |             sprintf(deltaPOC, "%s%d~", deltaPOC, rpsWriter->deltaPOC[i]);
      |                                    ^
In file included from /nix/store/2mr4j2cpi4x5piqzrsw37m1qa3i204ck-glibc-2.32-dev/include/stdio.h:866,
                 from /nix/store/rl6fsizmhhbd2wvw1vs4z4dzrlcc6sf9-gcc-9.3.0/include/c++/9.3.0/cstdio:42,
                 from /build/source/source/common/common.h:33,
                 from /build/source/source/encoder/ratecontrol.cpp:30:
/nix/store/2mr4j2cpi4x5piqzrsw37m1qa3i204ck-glibc-2.32-dev/include/bits/stdio2.h:38:34: note: '__builtin___sprintf_chk' output between 3 and 140 bytes into a destination of size 128
   38 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   39 |       __bos (__s), __fmt, __va_arg_pack ());
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source/encoder/ratecontrol.cpp:2993:33: warning: '~' directive writing 1 byte into a region of size between 0 and 39 [-Wformat-overflow=]
 2993 |             sprintf(bUsed, "%s%d~", bUsed, rpsWriter->bUsed[i]);
      |                                 ^
In file included from /nix/store/2mr4j2cpi4x5piqzrsw37m1qa3i204ck-glibc-2.32-dev/include/stdio.h:866,
                 from /nix/store/rl6fsizmhhbd2wvw1vs4z4dzrlcc6sf9-gcc-9.3.0/include/c++/9.3.0/cstdio:42,
                 from /build/source/source/common/common.h:33,
                 from /build/source/source/encoder/ratecontrol.cpp:30:
/nix/store/2mr4j2cpi4x5piqzrsw37m1qa3i204ck-glibc-2.32-dev/include/bits/stdio2.h:38:34: note: '__builtin___sprintf_chk' output between 3 and 42 bytes into a destination of size 40
   38 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   39 |       __bos (__s), __fmt, __va_arg_pack ());
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 35%] Built target encoder
make: *** [Makefile:149: all] Error 2
builder for '/nix/store/xp2ac2qngcpr0a9zvafn730wy0cl42hx-libx265-12-3.4.drv' failed with exit code 2
cannot build derivation '/nix/store/m6xys65bp1kdhzixgz5z934k2sx2yi9s-x265-3.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m6xys65bp1kdhzixgz5z934k2sx2yi9s-x265-3.4.drv' failed
```
and a little above this is a mention of actual errors, which I *presume* are the real issue here:
```
<command-line>: error: 'x265_12bit_interp_8tap_horiz_ps_8x32_neon' was not declared in this scope; did you mean 'x265_interp_8tap_horiz_ps_8x32_neon'?
/build/source/source/common/cpu.h:30:28: note: in definition of macro 'PFX3'
   30 | #define PFX3(prefix, name) prefix ## _ ## name
      |                            ^~~~~~
/build/source/source/common/cpu.h:32:28: note: in expansion of macro 'PFX2'
   32 | #define PFX(name)          PFX2(X265_NS, name)
      |                            ^~~~
/build/source/source/common/cpu.h:32:33: note: in expansion of macro 'X265_NS'
   32 | #define PFX(name)          PFX2(X265_NS, name)
      |                                 ^~~~~~~
/build/source/source/common/aarch64/asm-primitives.cpp:161:37: note: in expansion of macro 'PFX'
  161 |         p.pu[LUMA_8x32].luma_hps  = PFX(interp_8tap_horiz_ps_8x32_neon);
      |                                     ^~~
make[2]: *** [common/CMakeFiles/common.dir/build.make:82: common/CMakeFiles/common.dir/aarch64/asm-primitives.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
<command-line>: error: 'x265_12bit_interp_8tap_horiz_ps_12x16_neon' was not declared in this scope; did you mean 'x265_interp_8tap_horiz_ps_12x16_neon'?
/build/source/source/common/cpu.h:30:28: note: in definition of macro 'PFX3'
   30 | #define PFX3(prefix, name) prefix ## _ ## name
      |                            ^~~~~~
/build/source/source/common/cpu.h:32:28: note: in expansion of macro 'PFX2'
   32 | #define PFX(name)          PFX2(X265_NS, name)
      |                            ^~~~
/build/source/source/common/cpu.h:32:33: note: in expansion of macro 'X265_NS'
   32 | #define PFX(name)          PFX2(X265_NS, name)
      |                                 ^~~~~~~
/build/source/source/common/aarch64/asm-primitives.cpp:162:37: note: in expansion of macro 'PFX'
  162 |         p.pu[LUMA_12x16].luma_hps = PFX(interp_8tap_horiz_ps_12x16_neon);
      |                                     ^~~
<command-line>: error: 'x265_12bit_interp_8tap_horiz_ps_24x32_neon' was not declared in this scope; did you mean 'x265_interp_8tap_horiz_ps_24x32_neon'?
/build/source/source/common/cpu.h:30:28: note: in definition of macro 'PFX3'
   30 | #define PFX3(prefix, name) prefix ## _ ## name
      |                            ^~~~~~
```
**Notify maintainers**

cc. recent committers @titouanco and @r-burns, and maintainer @codyopel.

**Metadata**

 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.118, NixOS, 21.03pre246543.24c9b05ac53 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre248062.5265d49a36b"`
 - channels(nixos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - x265
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101288
