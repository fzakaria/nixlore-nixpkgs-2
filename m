From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Sun, 15 Aug 2021 18:11:45 +0000
Message-ID: <130847.c899090604@nixpkgs.nixlore.dev>
In-Reply-To: <130847@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#issuecomment-899090604
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the package, and apparently compiling the firmware for an ARM-based keyboard (`planck/rev6`) works:
```
❯ qmk compile -kb planck/rev6 -km default
Ψ Compiling keymap with make -j 1 planck/rev6:default


QMK Firmware 0.13.34
Making planck/rev6 with keymap default

arm-none-eabi-gcc (GNU Arm Embedded Toolchain 10-2020-q4-major) 10.2.1 20201103 (release)
Copyright (C) 2020 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Compiling: quantum/audio/muse.c                                                                     [OK]
...
Compiling: tmk_core/common/chibios/syscall-fallbacks.c                                              [OK]
Linking: .build/planck_rev6_default.elf                                                             [OK]
Creating binary load file for flashing: .build/planck_rev6_default.bin                              [OK]
Creating load file for flashing: .build/planck_rev6_default.hex                                     [OK]

Size after:
   text	   data	    bss	    dec	    hex	filename
      0	  52404	      0	  52404	   ccb4	.build/planck_rev6_default.hex

Copying planck_rev6_default.bin to qmk_firmware folder                                              [OK]
(Firmware size check does not yet support cortex-m4 microprocessors; skipping.)
```
However, compiling the firmware for an AVR-based keyboard (e.g., `planck/rev5`) fails:
```
❯ qmk compile -kb planck/rev5 -km default
Ψ Compiling keymap with make -j 1 planck/rev5:default


QMK Firmware 0.13.34
Making planck/rev5 with keymap default

avr-gcc (GCC) 8.4.0
Copyright (C) 2018 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Compiling: quantum/audio/muse.c                                                                     [OK]
...
Compiling: tmk_core/protocol/lufa/usb_util.c                                                        [OK]
Linking: .build/planck_rev5_default.elf                                                             [OK]
Creating load file for flashing: .build/planck_rev5_default.hex                                     [ERRORS]
 |
 | sh: avr-objcopy: command not found
 |
make[1]: *** [tmk_core/rules.mk:296: .build/planck_rev5_default.hex] Error 1
Make finished with errors
make: *** [Makefile:539: planck/rev5:default] Error 1
```
Apparently the problem here is that `avr-objcopy` is not directly provided by the `pkgsCross.avr.buildPackages.binutils` package, which is actually a wrapper — that executable is contained in the real `binutils` package, which is listed in `nix-support/propagated-user-env-packages` inside that `binutils-wrapper`. This is not a problem when `pkgsCross.avr.buildPackages.binutils` is used inside `mkShell` (therefore `shell.nix` inside `qmk_firmware` works), but apparently `buildPythonApplication` does not pick up extra PATH elements from `nix-support/propagated-user-env-packages` files of packages listed in `propagatedBuildInputs`, therefore the resulting PATH is incomplete and does not contain all required tools.

I don't know what would be a proper generic way to fix this problem, but I have been able to fix this particular instance by adding `pkgsCross.avr.buildPackages.binutils.bintools` to `propagatedBuildInputs` (it must be after `pkgsCross.avr.buildPackages.binutils` to make the wrapper work properly). The other thing that is added to `nix-support/propagated-user-env-packages` in that package is `.libc` (= `pkgsCross.avr.libcCross`), but it is already in the list.
