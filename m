From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Displaylink 55beta evdi v1100
Date: Tue, 11 Jan 2022 23:25:12 +0000
Message-ID: <154647.rc782599448@nixpkgs.nixlore.dev>
In-Reply-To: <154647.rc782576988@nixpkgs.nixlore.dev>
References: <154647@nixpkgs.nixlore.dev> <154647.rc782576988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154647#discussion_r782599448
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/evdi_fix_flags.diff b/pkgs/os-specific/linux/evdi/evdi_fix_flags.diff
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -2,7 +2,7 @@
> + # Copyright (c) 2015 - 2020 DisplayLink (UK) Ltd.
> + #
> + 
> +-FLAGS=-Werror -Wextra -Wall -Wmissing-prototypes -Wstrict-prototypes -Wno-error=missing-field-initializers -Werror=sign-compare
> ++FLAGS=-Wextra -Wall -Wmissing-prototypes -Wstrict-prototypes -Wno-error=missing-field-initializers

Does not work for me (partial build errors):

```
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/ypfs52m4sfzgzpggy9v85fmqz5y7718n-linux-5.15.13-dev/lib/modules/5.15.13/source/scripts/Makefile.build:277: /build/source/module/evdi_platform_drv.o] Error 1
make[2]: *** [/nix/store/ypfs52m4sfzgzpggy9v85fmqz5y7718n-linux-5.15.13-dev/lib/modules/5.15.13/source/Makefile:1868: /build/source/module] Error 2
make[2]: Leaving directory '/nix/store/ypfs52m4sfzgzpggy9v85fmqz5y7718n-linux-5.15.13-dev/lib/modules/5.15.13/build'
make[1]: *** [Makefile:81: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:8: all] Error 2
error: builder for '/nix/store/hvx8vxwlavi9082amav084my987yviyl-evdi-1.10.0.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/ypfs52m4sfzgzpggy9v85fmqz5y7718n-linux-5.15.13-dev/lib/modules/5.15.13/source/include/linux/usb.h:2039:56: warning: unused parameter 'ev' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-parameter-Wunused-parameter8;;]
       >  2039 | static inline void usb_led_activity(enum usb_led_event ev) {}
       >       |                                     ~~~~~~~~~~~~~~~~~~~^~
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/ypfs52m4sfzgzpggy9v85fmqz5y7718n-linux-5.15.13-dev/lib/modules/5.15.13/source/scripts/Makefile.build:277: /build/source/module/evdi_platform_drv.o] Error 1
       > make[2]: *** [/nix/store/ypfs52m4sfzgzpggy9v85fmqz5y7718n-linux-5.15.13-dev/lib/modules/5.15.13/source/Makefile:1868: /build/source/module] Error 2
       > make[2]: Leaving directory '/nix/store/ypfs52m4sfzgzpggy9v85fmqz5y7718n-linux-5.15.13-dev/lib/modules/5.15.13/build'
       > make[1]: *** [Makefile:81: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:8: all] Error 2
       For full logs, run 'nix log /nix/store/hvx8vxwlavi9082amav084my987yviyl-evdi-1.10.0.drv'.
error: 1 dependencies of derivation '/nix/store/bm83x4kii5j765d316yj9vw0hmr08q6m-displaylink-5.5.0-beta-59.118.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iwflqlpl0zhij4f3r57lgbbfxnqd5ma9-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bnhvkl8m5dp717mq46x7a892g4r1y87p-linux-5.15.13-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9g4hbwx666kz0siav5bws22r71f86hnm-nixos-system-bsMF42-22.05pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r1vm1d4y8iiqf4vbbg3nsif7ghpbchnl-nixops-machines.drv' failed to build
```

Maybe you have another idea?
