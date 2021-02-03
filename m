From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia failed to build for linux-5.10.11
Date: Wed, 03 Feb 2021 10:23:37 +0000
Message-ID: <111727.c772400318@nixpkgs.nixlore.dev>
In-Reply-To: <111727@nixpkgs.nixlore.dev>
References: <111727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111727#issuecomment-772400318
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After another run got a diff error

```sh
In file included from /nix/store/kaicsq9mskqvs7ww03rpz7cbjiwamh8i-glibc-2.31-dev/include/stdio.h:867,
                 from common/utils.h:4,
                 from common/utils.c:1:
/nix/store/kaicsq9mskqvs7ww03rpz7cbjiwamh8i-glibc-2.31-dev/include/bits/stdio2.h:67:10: note: '__builtin___snprintf_chk' output 15 or more bytes (assuming 270) into a destination of size 256
   67 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   68 |        __bos (__s), __fmt, __va_arg_pack ());
      |        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/a3fc4zqaiak11jks9zd579mz5v0li8bg-bash-4.4-p23/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DPACKAGE_NAME=\"HP\ Linux\ Imaging\ and\ Printing\" -DPACKAGE_TARNAME=\"hplip\" -DPACKAGE_VERSION=\"3.20.11\" -DPACKAGE_STRING=\"HP\ Linux\ Imaging\ and\ Printing\ 3.20.11\" -DPACKAGE_BUGREPORT=\"3.20.11\" -DPACKAGE_URL=\"\" -DPACKAGE=\"hplip\" -DVERSION=\"3.20.11\" -DSTDC_HEADERS=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_MEMORY_H=1 -DHAVE_STRINGS_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_UNISTD_H=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -DHAVE_LIBDL=1 -DHAVE_PTHREAD_H=1 -DHAVE_JPEGLIB_H=1 -DHAVE_UINT32_T=1 -DHAVE_LIBHPIP=1 -DHAVE_LIBHPIP=1 -DHAVE_LIBCRYPTO=1 -DHAVE_LIBNETSNMP=1 -DHAVE_NET_SNMP_NET_SNMP_CONFIG_H=1 -DHAVE_LIBAVAHI=1 -DHAVE_LIBAVAHI_CLIENT=1 -DHAVE_LIBAVAHI_COMMON=1 -DHAVE_AVAHI_CLIENT_CLIENT_H=1 -DHAVE_AVAHI_COMMON_MALLOC_H=1 -DHAVE_CUPS_CUPS_H=1 -DHAVE_LIBUSB_1_0_LIBUSB_H=1 -DHAVE_PYTHON3_8_PYTHON_H=1 -DHAVE_DBUS=1 -I. -Iip -Iio/hpmud -Iscan/sane -Iprnt/hpijs -Icommon/    -DCONFDIR=\"/nix/store/f6yapw39xn2jblbyf5z686iwqfw41xic-hplip-3.20.11/etc/hp\" -c -o xpad.lo `test -f 'ip/xpad.c' || echo './'`ip/xpad.c
/nix/store/a3fc4zqaiak11jks9zd579mz5v0li8bg-bash-4.4-p23/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DPACKAGE_NAME=\"HP\ Linux\ Imaging\ and\ Printing\" -DPACKAGE_TARNAME=\"hplip\" -DPACKAGE_VERSION=\"3.20.11\" -DPACKAGE_STRING=\"HP\ Linux\ Imaging\ and\ Printing\ 3.20.11\" -DPACKAGE_BUGREPORT=\"3.20.11\" -DPACKAGE_URL=\"\" -DPACKAGE=\"hplip\" -DVERSION=\"3.20.11\" -DSTDC_HEADERS=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_MEMORY_H=1 -DHAVE_STRINGS_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_UNISTD_H=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -DHAVE_LIBDL=1 -DHAVE_PTHREAD_H=1 -DHAVE_JPEGLIB_H=1 -DHAVE_UINT32_T=1 -DHAVE_LIBHPIP=1 -DHAVE_LIBHPIP=1 -DHAVE_LIBCRYPTO=1 -DHAVE_LIBNETSNMP=1 -DHAVE_NET_SNMP_NET_SNMP_CONFIG_H=1 -DHAVE_LIBAVAHI=1 -DHAVE_LIBAVAHI_CLIENT=1 -DHAVE_LIBAVAHI_COMMON=1 -DHAVE_AVAHI_CLIENT_CLIENT_H=1 -DHAVE_AVAHI_COMMON_MALLOC_H=1 -DHAVE_CUPS_CUPS_H=1 -DHAVE_LIBUSB_1_0_LIBUSB_H=1 -DHAVE_PYTHON3_8_PYTHON_H=1 -DHAVE_DBUS=1 -I. -Iip -Iio/hpmud -Iscan/sane -Iprnt/hpijs -Icommon/    -DCONFDIR=\"/nix/store/f6yapw39xn2jblbyf5z686iwqfw41xic-hplip-3.20.11/etc/hp\" -c -o xrotate.lo `test -f 'ip/xrotate.c' || echo './'`ip/xrotate.c
libtool: compile:  gcc "-DPACKAGE_NAME=\"HP Linux Imaging and Printing\"" -DPACKAGE_TARNAME=\"hplip\" -DPACKAGE_VERSION=\"3.20.11\" "-DPACKAGE_STRING=\"HP Linux Imaging and Printing 3.20.11\"" -DPACKAGE_BUGREPORT=\"3.20.11\" -DPACKAGE_URL=\"\" -DPACKAGE=\"hplip\" -DVERSION=\"3.20.11\" -DSTDC_HEADERS=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_MEMORY_H=1 -DHAVE_STRINGS_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_UNISTD_H=1 -DHAVE_DLFCN_H=1 -DLT_OBJDIR=\".libs/\" -DHAVE_LIBDL=1 -DHAVE_PTHREAD_H=1 -DHAVE_JPEGLIB_H=1 -DHAVE_UINT32_T=1 -DHAVE_LIBHPIP=1 -DHAVE_LIBHPIP=1 -DHAVE_LIBCRYPTO=1 -DHAVE_LIBNETSNMP=1 -DHAVE_NET_SNMP_NET_SNMP_CONFIG_H=1 -DHAVE_LIBAVAHI=1 -DHAVE_LIBAVAHI_CLIENT=1 -DHAVE_LIBAVAHI_COMMON=1 -DHAVE_AVAHI_CLIENT_CLIENT_H=1 -DHAVE_AVAHI_COMMON_MALLOC_H=1 -DHAVE_CUPS_CUPS_H=1 -DHAVE_LIBUSB_1_0_LIBUSB_H=1 -DHAVE_PYTHON3_8_PYTHON_H=1 -DHAVE_DBUS=1 -I. -Iip -Iio/hpmud -Iscan/sane -Iprnt/hpijs -Icommon/ -DCONFDIR=\"/nix/store/f6yapw39xn2jblbyf5z686iwqfw41xic-hplip-3.20.11/etc/hp\" -c ip/xjpg_dct.c  -fPIC -DPIC -o .libs/xjpg_dct.o
make[2]: *** [/nix/store/fp2zqza2zczys0x06sfwkggx9p0p784f-linux-5.10.11-dev/lib/modules/5.10.11/source/Makefile:1805: /build/kernel] Error 2
make[2]: Leaving directory '/nix/store/fp2zqza2zczys0x06sfwkggx9p0p784f-linux-5.10.11-dev/lib/modules/5.10.11/build'
make[1]: *** [Makefile:185: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/fp2zqza2zczys0x06sfwkggx9p0p784f-linux-5.10.11-dev/lib/modules/5.10.11/source'
make: *** [Makefile:81: modules] Error 2
builder for '/nix/store/9jzpm2lkp7rqjxfgbp3jc3naasadn3px-nvidia-x11-455.38-5.10.11.drv' failed with exit code 2
cannot build derivation '/nix/store/q3rmw8x0rxrrnf8bd2lfiwqgn4h9wsr6-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p7f6k8h71nq09jxp4l265qmm0fqi2964-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aic1yyh6258iq1z4ds21cd8rwdnz2jif-linux-5.10.11-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sgmvkc5hi0n5cyqj99h2lrr7c0n1fr2q-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jl3w2hi7wwjlgzbj646zcgfliq20chlw-nixos-system-p53-nixos-20.09.2936.90cec09c364.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jl3w2hi7wwjlgzbj646zcgfliq20chlw-nixos-system-p53-nixos-20.09.2936.90cec09c364.drv' failed
```
