From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker-miners: add darwin support
Date: Sun, 07 Aug 2022 09:42:29 +0000
Message-ID: <185453.c1207369277@nixpkgs.nixlore.dev>
In-Reply-To: <185453@nixpkgs.nixlore.dev>
References: <185453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185453#issuecomment-1207369277
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating the error on OfBorg:
```
[91/310] Compiling C object src/tracker-control/tracker-miner-fs-control-3.p/tracker-miner-files-index.c.o
FAILED: src/tracker-control/tracker-miner-fs-control-3.p/tracker-miner-files-index.c.o 
clang -Isrc/tracker-control/tracker-miner-fs-control-3.p -Isrc/tracker-control -I../src/tracker-control -I. -I.. -Isrc -I../src -Isrc/libtracker-miners-common -I../src/libtracker-miners-common -I/nix/store/0nsjhsdc5wsr0h2s5mnfr91h5bwxbmv1-glib-2.72.3-dev/include/glib-2.0 -I/nix/store/qxa8a3fxbw2l3qs0zhrvy3462cn31kx4-glib-2.72.3/lib/glib-2.0/include -I/nix/store/0nsjhsdc5wsr0h2s5mnfr91h5bwxbmv1-glib-2.72.3-dev/include -I/nix/store/0nsjhsdc5wsr0h2s5mnfr91h5bwxbmv1-glib-2.72.3-dev/include/gio-unix-2.0 -I/nix/store/nrin3fyjzkmcla564fyz3h34g6whiyda-icu4c-71.1-dev/include -I/nix/store/g2yxqh2yx4vqlqdcyz9zdxgfn1hy2syn-tracker-3.3.2-dev/include/tracker-3.0 -I/nix/store/g2yxqh2yx4vqlqdcyz9zdxgfn1hy2syn-tracker-3.3.2-dev/include/tracker-3.0/libtracker-sparql -I/nix/store/qhcixaf41cvqjhyrwm5257drhqwwnxqb-exempi-2.5.1/include/exempi-2.0 -I/nix/store/qhcixaf41cvqjhyrwm5257drhqwwnxqb-exempi-2.5.1/include -I/nix/store/www7399mx6d14daivd9z9jlpi4zx2ld8-libexif-0.6.24/include -I/nix/store/2a1j2r9l86s90mlldwn88v8zwpmc1wjj-libiptcdata-1.0.4/include/libiptcdata -I/nix/store/2a1j2r9l86s90mlldwn88v8zwpmc1wjj-libiptcdata-1.0.4/include -fcolor-diagnostics -Wall -Winvalid-pch -O0 -Wformat -Wformat-security -Wno-pointer-sign -DTRACKER_COMPILATION '-DG_LOG_DOMAIN="Tracker"' -DG_LOG_STRUCTURED=1 -DG_ENABLE_DEBUG -DG_ENABLE_CONSISTENCY_CHECKS -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -MD -MQ src/tracker-control/tracker-miner-fs-control-3.p/tracker-miner-files-index.c.o -MF src/tracker-control/tracker-miner-fs-control-3.p/tracker-miner-files-index.c.o.d -o src/tracker-control/tracker-miner-fs-control-3.p/tracker-miner-files-index.c.o -c ../src/tracker-control/tracker-miner-files-index.c
In file included from ../src/tracker-control/tracker-miner-files-index.c:26:
../src/libtracker-miner/tracker-miner.h:35:10: fatal error: 'libtracker-miner/tracker-miner-enum-types.h' file not found
#include <libtracker-miner/tracker-miner-enum-types.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/c7k67l3a9vvr5k4aadsihmziyxzhgcjq-tracker-miners-3.3.1.drv' failed with exit code 1;
```
I thought I've seen a similar error before, in libadwaita (#184297).
