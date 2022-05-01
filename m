From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Sun, 01 May 2022 11:46:50 +0000
Message-ID: <171069.c1114212882@nixpkgs.nixlore.dev>
In-Reply-To: <171069@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#issuecomment-1114212882
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Testing some random build by creating a separate `meson_0_62` package on e10da1c7f542515b609f8dfbcf788f3d85b14936, these fails for me)

babl
```
error: builder for '/nix/store/cpqdhwqn64z0il7kdy3kcf92dcx0rpb4-babl-0.1.90.drv' failed with exit code 1;
       last 10 log lines:
       > Project version: 0.1.90
       > C compiler for the host machine: gcc (gcc 11.2.0 "gcc (GCC) 11.2.0")
       > C linker for the host machine: gcc ld.bfd 2.38
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       > Program python3 found: YES (/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin/python3.9)
       >
       > meson.build:58:5: ERROR: configuration_data.set10 got unknown keyword arguments "Description"
       >
       > A full log can be found at /build/babl-0.1.90/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/cpqdhwqn64z0il7kdy3kcf92dcx0rpb4-babl-0.1.90.drv'.
```
libcamera
```
Found ninja-1.10.2 at /nix/store/ji13162vbhvjap9hkn39fbxnzkgcik9k-ninja-1.10.2/bin/ninja
meson: enabled parallel building
building
build flags: -j8 -l8
[1/378] Generating include/libcamera/gen-header with a custom command
[2/378] Compiling C object utils/ipu3/ipu3-unpack.p/ipu3-unpack.c.o
FAILED: utils/ipu3/ipu3-unpack.p/ipu3-unpack.c.o 
gcc -Iutils/ipu3/ipu3-unpack.p -Iutils/ipu3 -I../utils/ipu3 -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Werror -O0 -Wshadow -include config.h -MD -MQ utils/ipu3/ipu3-unpack.p/ipu3-unpack.c.o -MF utils/ipu3/ipu3-unpack.p/ipu3-unpack.c.o.d -o utils/ipu3/ipu3-unpack.p/ipu3-unpack.c.o -c ../utils/ipu3/ipu3-unpack.c
In file included from /nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/errno.h:25,
                 from ../utils/ipu3/ipu3-unpack.c:9:
/nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/features.h:412:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
  412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
cc1: all warnings being treated as errors
[3/378] Generating include/libcamera/formats_h with a custom command
[4/378] Generating include/libcamera/property_ids_h with a custom command
[5/378] Generating include/libcamera/internal/tp_header with a custom command
[6/378] Generating src/ipa-priv-key with a custom command
.........................................................................................+++++
....................................+++++
[7/378] Generating include/libcamera/control_ids_h with a custom command
[8/378] Generating include/libcamera/ipa/core_mojom_module with a custom command
[9/378] Generating utils/ipc/mojom_templates with a custom command
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/2vi97sd7svvdphwss9i59c7x7v6g11rf-libcamera-unstable-2022-01-03.drv' failed with exit code 1;
```
