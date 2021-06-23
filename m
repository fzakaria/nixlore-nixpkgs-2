From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: 0.13.0 -> 0.14.0
Date: Wed, 23 Jun 2021 16:09:42 +0000
Message-ID: <127897.c866972683@nixpkgs.nixlore.dev>
In-Reply-To: <127897@nixpkgs.nixlore.dev>
References: <127897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127897#issuecomment-866972683
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 happens :) I've started tracking the current status in the PR description. I'd aim to merge this once Sway 1.6.1 is out (or maybe a bit later if other releases/merges are imminent) and we might have to introduce `wlroots/0.13.nix` for some time.

@AndersonTorres I've just tested the `wio` build and it currently fails with:
```
[10/15] Compiling C object wio.p/main.c.otable-v1-protocol.h'.ated_wlr-layer-shell-unstable-v1-protocol.c.o
FAILED: wio.p/main.c.o
gcc -Iwio.p -I. -I.. -I../include -I/nix/store/60ncgyr2anh1r1h7c7i7p1hz3p56sg0w-cairo-1.16.0-dev/include/cairo -I/nix/store/fqfp27bm34jsis1bbdxfcl2ca9k7crwi-freetype-2.10.4-dev/include/freetype2 -I/nix/store/fqfp27bm34jsis1bbdxfcl2ca9k7crwi-freetype-2.10.4-dev/include -I/nix/store/36csrjsw98msm2av0za03gnf768hyng4-libdrm-2.4.106-dev/include -I/nix/store/36csrjsw98msm2av0za03gnf768hyng4-libdrm-2.4.106-dev/include/libdrm -I/nix/store/fmqjy32hds1gkanz9ljdybl9wkh9h3l6-wayland-1.19.0-dev/include -I/nix/store/dz6xfswjlybx9n7780zl7slgk7847m8l-wlroots-0.14.0/include -I/nix/store/d8p788lxsqp3kl10d86i9yhrcirk03dy-libxkbcommon-1.3.0-dev/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Werror -std=c11 -DWL_HIDE_DEPRECATED -DWLR_USE_UNSTABLE -Wno-unused-parameter -Wno-unused-result -Wundef -MD -MQ wio.p/main.c.o -MF wio.p/main.c.o.d -o wio.p/main.c.o -c ../main.c
../main.c:18:10: fatal error: wlr/types/wlr_gtk_primary_selection.h: No such file or directory
   18 | #include <wlr/types/wlr_gtk_primary_selection.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
Could you handle that and switch the package source over to your fork?
