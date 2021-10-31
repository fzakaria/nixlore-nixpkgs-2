From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Sun, 31 Oct 2021 15:03:44 +0000
Message-ID: <142602.rc739825980@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.077ceba2c18d@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.077ceba2c18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r739825980
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -34,12 +34,21 @@ stdenv.mkDerivation rec {
>      sha256 = "IeH1eYvN/adeq8QoBRSwiWq1b2VtTn5mAwuaJTXs3Jg=";
>    };
>  
> +  strictDeps = !withIntrospection;

```
pango> [97/152] Generating Pango-1.0.gir with a custom command00.10.p/libpango-1.0.so.0.4800.10.symbols[K
pango> FAILED: pango/Pango-1.0.gir
pango> /nix/store/8z27iv5k1sbm2vkrq3y50g0pbajrcrhh-gobject-introspection-1.70.0-dev/bin/g-ir-scanner --no-libtool --namespace=Pango --nsversion=1.0 --warn-all --output pango/Pango-1.0.gir --c-include=pango/pango.h --quiet -I/build/pango-1.48.10/pango -I/build/pango-1.48.10/build/pango -I./. -I../. -I./pango/. -I../pango/. --filelist=/build/pango-1.48.10/build/pango/libpango-1.0.so.0.4800.10.p/Pango_1.0_gir_filelist --include=HarfBuzz-0.0 --include=GObject-2.0 --include=cairo-1.0 --symbol-prefix=pango --identifier-prefix=Pango --pkg-export=pango --cflags-begin -D_POSIX_C_SOURCE=200809L -D_POSIX_THREAD_SAFE_FUNCTIONS -D_GNU_SOURCE -I./. -I../. -I./pango/. -I../pango/. -I/nix/store/wbvvi6jsrpm368ga6x7wd2j7z3b6yrhs-glib-2.70.0-dev/include/glib-2.0 -I/nix/store/hglhdivhj6dya46xx05bsmr68azwp92d-glib-2.70.0/lib/glib-2.0/include -I/nix/store/wbvvi6jsrpm368ga6x7wd2j7z3b6yrhs-glib-2.70.0-dev/include -I/nix/store/bdn4pwhfy0fclc7h768ni8gnhl029wmq-fribidi-1.0.10/include/fribidi -I/nix/store/iarxmv8cv59f8zmdf22ywacl56wr7syx-libthai-0.1.28-dev/include -I/nix/store/9fgrfhjrhwmaxpl3qlw29n9axmg2wb2y-harfbuzz-2.8.2-dev/include/harfbuzz -I/nix/store/hf26kkychqkwh7xij0kg59glsjshkzjz-fontconfig-2.13.94-dev/include -I/nix/store/21g6l30yh4x09hbkpk302dp85ikyrwfm-freetype-2.11.0-dev/include/freetype2 -I/nix/store/1lbxskz6sn91kh2vrrmf4qscp7zxcmmw-xorgproto-2021.5/include -I/nix/store/0hi9f9lf8xv35r5wifnqak3m0v0fk9xs-libXrender-0.9.10-dev/include -I/nix/store/vmxvjxi972fpd6bvc8dispb1i77cq3am-libX11-1.7.2-dev/include -I/nix/store/f26d1agr7zjz0x3rgc3d1fc25p7riagq-libXft-2.3.4-dev/include -I/nix/store/i89g3lb6ndbgfw3dgzdkgc7ncqp2cs18-cairo-1.16.0-dev/include/cairo -I/nix/store/21g6l30yh4x09hbkpk302dp85ikyrwfm-freetype-2.11.0-dev/include -I/nix/store/8z27iv5k1sbm2vkrq3y50g0pbajrcrhh-gobject-introspection-1.70.0-dev/include/gobject-introspection-1.0 --cflags-end --add-include-path=/nix/store/8z27iv5k1sbm2vkrq3y50g0pbajrcrhh-gobject-introspection-1.70.0-dev/share/gir-1.0 -L./pango --library pango-1.0 --extra-library=m -L/nix/store/hglhdivhj6dya46xx05bsmr68azwp92d-glib-2.70.0/lib --extra-library=glib-2.0 --extra-library=gobject-2.0 --extra-library=gio-2.0 -L/nix/store/bdn4pwhfy0fclc7h768ni8gnhl029wmq-fribidi-1.0.10/lib --extra-library=fribidi -L/nix/store/2d7qnp3whrbr41mp9mhf2ipimb04arnb-libthai-0.1.28/lib --extra-library=thai -L/nix/store/kffy24h2iphb93rrmm6kvd28bl24947f-harfbuzz-2.8.2/lib --extra-library=harfbuzz -L/nix/store/634ia5si5cr9qd1kim5jflwkvczg3v4l-fontconfig-2.13.94-lib/lib -L/nix/store/hib60qcr4dl53x1g376fpqfrc02w0jrv-freetype-2.11.0/lib --extra-library=fontconfig --extra-library=freetype -L/nix/store/z2i3lnq92k05vrjhifai1vdczxpr8wpx-libXrender-0.9.10/lib -L/nix/store/cvknal47kqp9b4lndn678wc70wiiykf2-libX11-1.7.2/lib --extra-library=Xrender --extra-library=X11 -L/nix/store/420d42rc4iyjbsg11lca110afc764vqw-libXft-2.3.4/lib --extra-library=Xft -L/nix/store/q1x1sj9kwrnjn0qk1607knxyay6mah2d-cairo-1.16.0/lib --extra-library=cairo --extra-library=harfbuzz-gobject -L/nix/store/rd8na9jgqgvp4k1razyxlxdi15416l57-gobject-introspection-1.70.0/lib --extra-library=girepository-1.0 --sources-top-dirs /build/pango-1.48.10/subprojects/ --sources-top-dirs /build/pango-1.48.10/build/subprojects/
pango> Couldn't find include 'HarfBuzz-0.0.gir' (search path: '['/nix/store/8z27iv5k1sbm2vkrq3y50g0pbajrcrhh-gobject-introspection-1.70.0-dev/share/gir-1.0', '/nix/store/8z27iv5k1sbm2vkrq3y50g0pbajrcrhh-gobject-introspection-1.70.0-dev/share', '/nix/store/dvjlviry8rrcrgaxj63q95wxzxagjbpg-pkg-config-wrapper-0.29.2/share/gir-1.0', '/nix/store/fvwk5kbk1rifxjva4j2j40isj80v5yb7-meson-0.57.1/share/gir-1.0', '/nix/store/y5v8rk457phrv71jc9slx3a58lyvdmll-ninja-1.10.2/share/gir-1.0', '/nix/store/wbvvi6jsrpm368ga6x7wd2j7z3b6yrhs-glib-2.70.0-dev/share/gir-1.0', '/nix/store/gxwpxk04i6appwhv5zsmx2rm4zjr10bd-zlib-1.2.11/share/gir-1.0', '/nix/store/vw7v3r8zgxp5kgc6m736zb98ybbrcfa4-gettext-0.21/share/gir-1.0', '/nix/store/hglhdivhj6dya46xx05bsmr68azwp92d-glib-2.70.0/share/gir-1.0', '/nix/store/8z27iv5k1sbm2vkrq3y50g0pbajrcrhh-gobject-introspection-1.70.0-dev/share/gir-1.0', '/nix/store/rwlxhp31mfkazphzfyfzlvvkqxywqfpm-gi-docgen-2021.8/share/gir-1.0', '/nix/store/dmff68nlqclkjwk7x2ss7ayk9xgxycwl-python3-3.9.6/share/gir-1.0', '/nix/store/c7mwhb56d18aj4nl0g2hs2203cn6z5pk-patchelf-0.13/share/gir-1.0', '/nix/store/8z27iv5k1sbm2vkrq3y50g0pbajrcrhh-gobject-introspection-1.70.0-dev/share/gir-1.0', '/nix/store/8z27iv5k1sbm2vkrq3y50g0pbajrcrhh-gobject-introspection-1.70.0-dev/share/gir-1.0', '/usr/share/gir-1.0']')
pango> [98/152] Generating symbol file pango/libpango-1.0.so.0.4800.10.p/libpango-1.0.so.0.4800.10.symbols
pango> ninja: build stopped: subcommand failed.
```
