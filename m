From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Thu, 02 Mar 2023 19:09:27 +0000
Message-ID: <218143.c1452417301@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1452417301
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like webkitgtk is still partly broken (building epiphany):
```
gcc -Iembed/web-process-extension/libephywebprocessextension.so.p -Iembed/web-process-extension -I../embed/web-process-extension -Ilib -I../lib -I. -I.. -I../lib/contrib -I../lib/history -I../lib/safe-browsing -Ilib/sync -I../lib/sync -I../lib/sync/debug -I/nix/store/n8pa2zx0dz9n1rmx6dksmpgx5sp2djz1-cairo-1.16.0-dev/include/cairo -I/nix/store/ybd7brnb5kavanvz40mg2p5pmgnczi85-freetype-2.12.1-dev/include/freetype2 -I/nix/store/ybd7brnb5kavanvz40mg2p5pmgnczi85-freetype-2.12.1-dev/include -I/nix/store/dp32rsnj68s56cv2y5v2f2ks2wvbcnah-glib-2.75.3-dev/include -I/nix/store/dp32rsnj68s56cv2y5v2f2ks2wvbcnah-glib-2.75.3-dev/include/glib-2.0 -I/nix/store/v25pz7x5d35jcvyaqij04qw8ccl7sx63-glib-2.75.3/lib/glib-2.0/include -I/nix/store/z8hilcj0z7j7d9bkakn181ayhq90s29l-gdk-pixbuf-2.42.10-dev/include/gdk-pixbuf-2.0 -I/nix/store/dp32rsnj68s56cv2y5v2f2ks2wvbcnah-glib-2.75.3-dev/include/gio-unix-2.0 -I/nix/store/dsj7vaz08ccmk0dhsvb4pl1nvv6lf4mz-gsettings-desktop-schemas-44.beta/include/gsettings-desktop-schemas -I/nix/store/6976l6kykvh2abckizavv66y08p1la3q-gtk4-4.9.4-dev/include/gtk-4.0 -I/nix/store/ab83qk4ywjl50m9bqnf3pnv0qa88nxwg-graphene-1.10.8-dev/include/graphene-1.0 -I/nix/store/691my9sj3wszfcbhdas88yn9s9xjx7wy-graphene-1.10.8/lib/graphene-1.0/include -I/nix/store/qw83q8vwmazcqgx3dg030m02fid0iy53-pango-1.50.13-dev/include/pango-1.0 -I/nix/store/zcmk8035dqvhyb3s0i8i4ibd6a43jhsl-harfbuzz-7.0.0-dev/include/harfbuzz -I/nix/store/4xaiyc5fcggxn3jmvndmrvig140xfv21-json-glib-1.6.6-dev/include/json-glib-1.0 -I/nix/store/xzdnzsgv6p1lncf2ab3lr35g0khwbjys-libadwaita-1.3.beta-dev/include/libadwaita-1 -I/nix/store/094kmma5mcsb9ivmcgxnc9n70plcfyyg-libsecret-0.20.5-dev/include/libsecret-1 -I/nix/store/b6js1wiq0pg6d0dcd8mz36l8qv1zp1yw-libsoup-3.3.1-dev/include/libsoup-3.0 -I/nix/store/0z5wasald7dmipjpbx8kw31pj0kzjxpg-libxml2-2.10.3-dev/include/libxml2 -I/nix/store/995hryll64vs6sh4dcaskxzhf8wqdw8z-libportal-gtk4-0.6-dev/include -I/nix/store/i1h2yf133m4rfzgfgl0zdxjxniyy6kvg-sqlite-3.40.1-dev/include -I/nix/store/03g002wra6h76hl6d2gcrnfsbpm7zc3g-webkitgtk-2.39.90+abi=6.0-dev/include/webkitgtk-6.0 -I/nix/store/d5sfvi0cvg8zkvg4qahxlj1822i47knj-nettle-3.8.1-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu11 -Werror=declaration-after-statement -Werror=implicit-function-declaration -Wno-cast-function-type -Wno-missing-field-initializers -Wno-unused-parameter -fPIC -mfpmath=sse -msse -msse2 -pthread -mfpmath=sse -msse -msse2 -mfpmath=sse -msse -msse2 -mfpmath=sse -msse -msse2 -mfpmath=sse -msse -msse2 -MD -MQ embed/web-process-extension/libephywebprocessextension.so.p/ephy-web-process-extension.c.o -MF embed/web-process-extension/libephywebprocessextension.so.p/ephy-web-process-extension.c.o.d -o embed/web-process-extension/libephywebprocessextension.so.p/ephy-web-process-extension.c.o -c ../embed/web-process-extension/ephy-web-process-extension.c
../embed/web-process-extension/ephy-web-process-extension.c:42:10: fatal error: JavaScriptCore/JavaScript.h: No such file or directory
   42 | #include <JavaScriptCore/JavaScript.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
