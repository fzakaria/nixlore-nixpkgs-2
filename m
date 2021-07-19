From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-todo: 40.0 -> 40.1
Date: Mon, 19 Jul 2021 22:56:24 +0000
Message-ID: <127223.c882913628@nixpkgs.nixlore.dev>
In-Reply-To: <127223@nixpkgs.nixlore.dev>
References: <127223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127223#issuecomment-882913628
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like some dependency might be improperly declared, cannot reproduce that locally.
> 
> ```
> [39/216] Compiling C object src/plugins/libplugins.a.p/eds_gtd-plugin-eds.c.o
> FAILED: src/plugins/libplugins.a.p/eds_gtd-plugin-eds.c.o
> gcc -Isrc/plugins/libplugins.a.p -Isrc/plugins -I../src/plugins -I../src/animation -I../src/core -Isrc/gui -I../src/gui -I../src/models -Isrc -I../src -Isrc/plugins/all-tasks-panel -Isrc/plugins/background -Isrc/plugins/dark-theme -Isrc/plugins/eds -Isrc/plugins/inbox-panel -Isrc/plugins/next-week-panel -Isrc/plugins/night-light -Isrc/plugins/peace -Isrc/plugins/task-lists-workspace -Isrc/plugins/today-panel -Isrc/plugins/welcome -I/nix/store/fp0r3qz04wq4gx4jar1cp5xn9cm834n4-glib-2.68.2-dev/include/glib-2.0 -I/nix/store/24lgqdbdzy31k0i2dh6s51g2ayy6cpyl-glib-2.68.2/lib/glib-2.0/include -I/nix/store/fp0r3qz04wq4gx4jar1cp5xn9cm834n4-glib-2.68.2-dev/include -I/nix/store/zpdm1hfjb9anmi89pssg1mryakgpjmfm-gtk4-4.2.1-dev/include/gtk-4.0 -I/nix/store/60ncgyr2anh1r1h7c7i7p1hz3p56sg0w-cairo-1.16.0-dev/include/cairo -I/nix/store/fqfp27bm34jsis1bbdxfcl2ca9k7crwi-freetype-2.10.4-dev/include/freetype2 -I/nix/store/fqfp27bm34jsis1bbdxfcl2ca9k7crwi-freetype-2.10.4-dev/include -I/nix/store/r16shzjkyj539hyzr3m7v374mkiy87qd-gdk-pixbuf-2.42.6-dev/include/gdk-pixbuf-2.0 -I/nix/store/83rl6vmzv2b7ib2glaa37mlkxzp53p9b-graphene-1.10.6/include/graphene-1.0 -I/nix/store/83rl6vmzv2b7ib2glaa37mlkxzp53p9b-graphene-1.10.6/lib/graphene-1.0/include -I/nix/store/x805vlv62fwqw2k0sskfg7zayshjhf71-pango-1.48.4-dev/include/pango-1.0 -I/nix/store/6j9vj5g76sc31ff9n40vjf79kygjyzj9-harfbuzz-2.8.0-dev/include/harfbuzz -I/nix/store/x1dazris88wqm2pk056rznfn2xn0f2jy-vulkan-headers-1.2.162.0/include -I/nix/store/snlp941gkskzx3vkdr1aja82pssbn0mn-libadwaita-1.0.0-alpha.1-dev/include/libadwaita-1 -I/nix/store/flypwmc91ql535dz3w4bbf6gi3lqg97n-gnome-online-accounts-3.40.0-dev/include/goa-1.0 -I/nix/store/4apz00q80672anyy2xh6a2aycziiwawv-gnome-online-accounts-3.40.0/lib/goa-1.0/include -I/nix/store/ljmdsq13db1zrz447lzm57xm0w52xhfy-libpeas-1.30.0-dev/include/libpeas-1.0 -I/nix/store/0s07hiwij5jccxa5xm76nr70lsh6xdwp-gobject-introspection-1.68.0-dev/include/gobject-introspection-1.0 -I/nix/store/zlnk3z3rn71vxdd13zsd3mxbbh6s5xda-libportal-0.4-dev/include -I/nix/store/k80ywj5pxlkk58v95pw8lya44fbd9wnh-evolution-data-server-3.40.2-dev/include/evolution-data-server -I/nix/store/8hbgxbz6xpp6np8592ljl37i4ialx3sf-libsecret-0.20.4-dev/include/libsecret-1 -I/nix/store/qpbrw264lk70kgd2y8cll5igd9hxxq0p-libical-3.0.10-dev/include -I/nix/store/r0ii9hivq8zzjyz99343apkmxflf605z-libsoup-2.72.0-dev/include/libsoup-2.4 -I/nix/store/63v367962b0glfq2i11r5y0xs0baykcj-libxml2-2.9.12-dev/include/libxml2 -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -DHAVE_CONFIG_H -fPIC -pthread -mfpmath=sse -msse -msse2 -mfpmath=sse -msse -msse2 -MD -MQ src/plugins/libplugins.a.p/eds_gtd-plugin-eds.c.o -MF src/plugins/libplugins.a.p/eds_gtd-plugin-eds.c.o.d -o src/plugins/libplugins.a.p/eds_gtd-plugin-eds.c.o -c ../src/plugins/eds/gtd-plugin-eds.c
> In file included from ../src/plugins/eds/gtd-plugin-eds.h:21,
>                  from ../src/plugins/eds/gtd-plugin-eds.c:21:
> ../src/gnome-todo.h:24:10: fatal error: gtd-enum-types.h: No such file or directory
>    24 | #include "gtd-enum-types.h"
>       |          ^~~~~~~~~~~~~~~~~~
> compilation terminated.
> ```

https://gitlab.gnome.org/GNOME/gnome-todo/-/issues/380

reproducible with 
`nix-build -j1 '.' -A gnome.gnome-todo --cores 1`
~~looking into it~~ cant figure it out
