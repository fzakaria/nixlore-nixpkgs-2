From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add musl patches
Date: Tue, 26 Oct 2021 05:25:00 +0000
Message-ID: <141973.c951573309@nixpkgs.nixlore.dev>
In-Reply-To: <141973@nixpkgs.nixlore.dev>
References: <141973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141973#issuecomment-951573309
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm how to test this? pkgsMusl.bluez failed while building systemd-minimal for me with:
```
FAILED: systemd-update-utmp.p/src_update-utmp_update-utmp.c.o
gcc -Isystemd-update-utmp.p -I. -I.. -Isrc/basic -I../src/basic -Isrc/fundamental -I../src/fundamental -Isrc/systemd -I../src/systemd -I../src/libsystemd/sd-bus -I../src/libsystemd/sd-device -I../src/libsystemd/sd-event -I../src/libsystemd/sd-hwdb -I../src/libsystemd/sd-id128 -I../src/libsystemd/sd-journal -I../src/libsystemd/sd-netlink -I../src/libsystemd/sd-network -I../src/libsystemd/sd-resolve -Isrc/shared -I../src/shared -I/nix/store/6xyn8q9l49zazcnckb5ln6j26j87fxwg-audit-2.8.5-dev/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu99 -Wno-format-signedness -Wno-missing-field-initializers -Wno-unused-parameter -Wno-unused-result -Wdate-time -Wendif-labels -Werror=format=2 -Werror=implicit-function-declaration -Werror=incompatible-pointer-types -Werror=overflow -Werror=return-type -Werror=shift-count-overflow -Werror=shift-overflow=2 -Werror=undef -Wfloat-equal -Wimplicit-fallthrough=5 -Winit-self -Wlogical-op -Wmissing-include-dirs -Wmissing-noreturn -Wnested-externs -Wold-style-definition -Wpointer-arith -Wredundant-decls -Wshadow -Wstrict-aliasing=2 -Wstrict-prototypes -Wsuggest-attribute=noreturn -Wwrite-strings -Werror=missing-declarations -Werror=missing-prototypes -fdiagnostics-show-option -ffast-math -fno-common -fno-strict-aliasing -fstack-protector -fstack-protector-strong -fvisibility=hidden --param=ssp-buffer-size=4 -ffunction-sections -fdata-sections -Werror=shadow -include config.h -fPIE -MD -MQ systemd-update-utmp.p/src_update-utmp_update-utmp.c.o -MF systemd-update-utmp.p/src_update-utmp_update-utmp.c.o.d -o systemd-update-utmp.p/src_update-utmp_update-utmp.c.o -c ../src/update-utmp/update-utmp.c
In file included from ../src/update-utmp/update-utmp.c:23:
../src/basic/stdio-util.h:4:10: fatal error: printf.h: No such file or directory
    4 | #include <printf.h>
      |          ^~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.
builder for '/nix/store/qa9zx1hv1crzbfyn2q7p4bjmmmigl3jn-systemd-minimal-249.4.drv' failed with exit code 1
cannot build derivation '/nix/store/50k50aizx1045ngy3wrba463vxq7g7d4-libfido2-1.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nlcdbs5cffdxz7lr1wdi0ngc1mjwzqw0-lvm2-2.03.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d1zfyrk5jaryhn1x8bq2inlckaxhclm6-systemd-249.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wlz2zl9racccspixw0pzc0pwa1yd60bf-bluez-5.61.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wlz2zl9racccspixw0pzc0pwa1yd60bf-bluez-5.61.drv' failed
```
