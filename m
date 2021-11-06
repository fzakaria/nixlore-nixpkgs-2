From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 6.20 -> 6.21
Date: Sat, 06 Nov 2021 12:20:12 +0000
Message-ID: <144845.c962443530@nixpkgs.nixlore.dev>
In-Reply-To: <144845@nixpkgs.nixlore.dev>
References: <144845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144845#issuecomment-962443530
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144845` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wineUnstable (winePackages.unstable)

  19 packages built:

- grapejuice
- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- winbox
- wineStaging (wine-staging)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull
- winePackages.staging
- winePackages.unstableFull
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.unstable
- wineWowPackages.unstableFull
- yabridge
- yabridgectl

    Hmm, unexpected compiler crash:
```
[...]
i686-w64-mingw32-gcc -c -o dlls/ddraw/device.cross.o dlls/ddraw/device.c -Idlls/ddraw -Iinclude -Iinclude/msvcrt -D__WINESRC__ \
  -D_UCRT -D__WINE_PE_BUILD -Wall -fno-strict-aliasing -Wdeclaration-after-statement -Wempty-body \
  -Wignored-qualifiers -Winit-self -Wno-packed-not-aligned -Wshift-overflow=2 -Wstrict-prototypes \
  -Wtype-limits -Wunused-but-set-parameter -Wvla -Wwrite-strings -Wpointer-arith -Wlogical-op \
  -Wabsolute-value -fno-omit-frame-pointer -gdwarf-2 -gstrict-dwarf -g -O2
during RTL pass: final
dlls/ddraw/device.c: In function 'd3d_device3_GetStats':
dlls/ddraw/device.c:654:1: internal compiler error: Segmentation fault
  654 | }
      | ^
0xb3750f crash_signal
        ../../gcc-10.3.0/gcc/toplev.c:328
0x83c593 NEXT_INSN(rtx_insn const*)
        ../../gcc-10.3.0/gcc/rtl.h:1469
0x83c593 final_1
        ../../gcc-10.3.0/gcc/final.c:2034
0x83cd24 rest_of_handle_final
        ../../gcc-10.3.0/gcc/final.c:4658
0x83cd24 execute
        ../../gcc-10.3.0/gcc/final.c:4736
Please submit a full bug report,
with preprocessed source if appropriate.
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
make: *** [Makefile:45713: dlls/ddraw/device.cross.o] Error 1
```
EDIT: It magically worked when building 'by hand' via `nix-build -A wineUnstable`.
