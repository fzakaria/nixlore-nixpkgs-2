From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xreader: Backport meson 1.2 fix
Date: Sat, 05 Aug 2023 11:57:37 +0000
Message-ID: <247322.c1666484825@nixpkgs.nixlore.dev>
In-Reply-To: <247322@nixpkgs.nixlore.dev>
References: <247322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247322#issuecomment-1666484825
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced the build issue

```
[283/283] Linking target shell/xreader
FAILED: shell/xreader 
gcc  -o shell/xreader shell/xreader.p/main.c.o -Wl,--as-needed -Wl,--no-undefined -Wl,--whole-archive -Wl,--start-group shell/libshell.a -Wl,--no-whole-archive '-Wl,-rpath,$ORIGIN/../libview:$ORIGIN/../libdocument' -Wl,-rpath-link,/build/source/build/libview -Wl,-rpath-link,/build/source/build/libdocument libview/libxreaderview.so.3.0.0 libdocument/libxreaderdocument.so.3.0.0 /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib/libgio-2.0.so /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib/libgobject-2.0.so /nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib/libglib-2.0.so /nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38/lib/libgtk-3.so /nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38/lib/libgdk-3.so /nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14/lib/libpangocairo-1.0.so /nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14/lib/libpango-1.0.so /nix/store/hr1npfdykac8psjqipacikrs5m1bflja-harfbuzz-7.3.0/lib/libharfbuzz.so /nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib/libatk-1.0.so /nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0/lib/libcairo-gobject.so /nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0/lib/libcairo.so /nix/store/122746rd8anlrbxwdf0swc393rwqia6k-gdk-pixbuf-2.42.10/lib/libgdk_pixbuf-2.0.so -L/nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38/lib -L/nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib -L/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib -L/nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0/lib -L/nix/store/122746rd8anlrbxwdf0swc393rwqia6k-gdk-pixbuf-2.42.10/lib -L/nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14/lib -L/nix/store/hr1npfdykac8psjqipacikrs5m1bflja-harfbuzz-7.3.0/lib -lz /nix/store/d0kd5ci8dm0zp3wbaw2lmcdapagd9zsd-libsecret-0.20.5/lib/libsecret-1.so -lm /nix/store/c7acmnkiis4v882n4h1885v7riqhrg7k-xapp-2.6.1/lib/libxapp.so -L/nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38/lib -L/nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib -L/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib -L/nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0/lib -L/nix/store/122746rd8anlrbxwdf0swc393rwqia6k-gdk-pixbuf-2.42.10/lib -L/nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14/lib -L/nix/store/hr1npfdykac8psjqipacikrs5m1bflja-harfbuzz-7.3.0/lib -L/nix/store/c7acmnkiis4v882n4h1885v7riqhrg7k-xapp-2.6.1/lib -lz -L/nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38/lib -L/nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib -L/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib -L/nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0/lib -L/nix/store/122746rd8anlrbxwdf0swc393rwqia6k-gdk-pixbuf-2.42.10/lib -L/nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14/lib -L/nix/store/hr1npfdykac8psjqipacikrs5m1bflja-harfbuzz-7.3.0/lib -lz -L/nix/store/9f63g8hd0f2iyxzpw41jrr9qqqhcfdab-gtk+3-3.24.38/lib -L/nix/store/aqkivvb4dbqnha0b1dmf2njss5za9xv3-at-spi2-core-2.48.3/lib -L/nix/store/fr53rm643lg0rp4qmgzzpwsz5xxdqwk0-glib-2.76.3/lib -L/nix/store/48c5anws5w6gxwlxbdxp6z2nafvpqv2c-cairo-1.16.0/lib -L/nix/store/122746rd8anlrbxwdf0swc393rwqia6k-gdk-pixbuf-2.42.10/lib -L/nix/store/ckl1bcsknfh1r2kihp9zkdp6bmmfj2fc-pango-1.50.14/lib -L/nix/store/hr1npfdykac8psjqipacikrs5m1bflja-harfbuzz-7.3.0/lib -L/nix/store/c7acmnkiis4v882n4h1885v7riqhrg7k-xapp-2.6.1/lib -lz -Wl,--end-group
/nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: shell/../cut-n-paste/totem-screensaver/libtotemscrsaver.a.p/totem-scrsaver.c.o: undefined reference to symbol 'XUnlockDisplay'
/nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: /nix/store/idj6yy3j1gxd4d6z0vy4smm9as6d9iyg-libX11-1.8.6/lib/libX11.so.6: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.
```

And confirm with this patch applied the app starts at runtime with & without the meson bump (as mentioned in the upstream issue).
