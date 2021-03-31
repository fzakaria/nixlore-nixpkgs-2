From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam / gtk+3 broken on master
Date: Wed, 31 Mar 2021 16:25:00 +0000
Message-ID: <118155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118155
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gtk+3` is broken on master
```
       > FAILED: docs/reference/libtracker-sparql/examples/writeonly-example.p/writeonly-example.c.o
       > gcc -Idocs/reference/libtracker-sparql/examples/writeonly-example.p -Idocs/reference/libtracker-sparql/examples -I../docs/reference/libtracker-sparql/examples -Isrc -I../src -I/nix/store/w98bzaw8cgpd3h9vwhg0qs2qgm96wxg0-glib-2.66.8-dev/include/glib-2.0 -I/nix/store/l8k9ji93sb9yd6mfig1jgh4g0imr7ygx-glib-2.66.8/lib/glib-2.0/include -I/nix/store/w98bzaw8cgpd3h9vwhg0qs2qgm96wxg0-glib-2.66.8-dev/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wformat -Wformat-security -Wno-pointer-sign -DTRACKER_COMPILATION '-DG_LOG_DOMAIN="Tracker"' -DG_LOG_STRUCTURED=1 -MD -MQ docs/reference/libtracker-sparql/examples/writeonly-example.p/writeonly-example.c.o -MF docs/reference/libtracker-sparql/examples/writeonly-example.p/writeonly-example.c.o.d -o docs/reference/libtracker-sparql/examples/writeonly-example.p/writeonly-example.c.o -c ../docs/reference/libtracker-sparql/examples/writeonly-example.c
       > In file included from ../docs/reference/libtracker-sparql/examples/writeonly-example.c:1:
       > ../src/libtracker-sparql/tracker-sparql.h:36:10: fatal error: libtracker-sparql/tracker-sparql-enum-types.h: No such file or directory
       >    36 | #include <libtracker-sparql/tracker-sparql-enum-types.h>
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > [32/168] Generating tracker-enum-types.h with a custom command (wrapped by meson to capture output)ls[Kresdump.vala src/libtracker-sparql/tracker-sparql-3.0.vapi
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/rpaqyf426i2lv6q478kzfy2882cxgp30-tracker-3.0.3.drv'.
 ```
 The header is from `gnome3.tracker`, which seems to be passed
 ```
 $ nix-locate libtracker-sparql/tracker-sparql-enum-types.h
gnome3.tracker.dev                                  916 r /nix/store/cqdzv09xdwqbkz9ymajgmch5fs5n4lvb-tracker-3.0.1-dev/include/tracker-3.0/libtracker-sparql/tracker-sparql-enum-types.h
$ nix show-derivation /nix/store/biqlzpi9blxhqa270ppckdlz42visxbr-gtk+3-3.24.27.drv | grep tracker
      "/nix/store/rpaqyf426i2lv6q478kzfy2882cxgp30-tracker-3.0.3.drv": [
      "buildInputs": "/nix/store/ldzagpm90b9577ibxk6k73sgk8knm64k-libxkbcommon-1.1.0-dev /nix/store/3w4hvwb5bjrhafx5g0ahj020p8vy68zk-epoxy-1.5.4-dev /nix/store/s66rfjj9rpwbi2dls044jjn527x8vxd2-json-glib-1.6.2-dev /nix/store/z526yrbi0lmpcfcam8cccqgpmpj4h34d-iso-codes-4.6.0 /nix/store/w7glqhm22zhscawjhy1nv382ypr3d8cc-tracker-3.0.3-dev",
      "mesonFlags": "-Dgtk_doc=true -Dtests=false -Dtracker3=true -Dbroadway_backend=true",
```
I haven't pin-pointed the failing commit yet, but it looks like meson isn't getting the include path correctly.

cc @NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118155
