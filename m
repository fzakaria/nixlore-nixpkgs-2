From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/noXlibs breaks gtk2 / gtk3 / gtk4
Date: Fri, 27 Aug 2021 08:18:58 +0000
Message-ID: <135810.c907020113@nixpkgs.nixlore.dev>
In-Reply-To: <135810@nixpkgs.nixlore.dev>
References: <135810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135810#issuecomment-907020113
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jre8_headless fails to build similarly.

Given
```
    environment.noXlibs = true;
    environment.systemPackages = [ pkgs.jre8_headless ];
```
  Build log
```
these derivations will be built:
  /nix/store/0gvhf60g0vaxxp27h8va6s6xa5wrg2ay-gtk+3-3.24.27.drv
  /nix/store/mijrbfkzsx7gf96im8v3m3skgkbmga1g-adoptopenjdk-hotspot-bin-8.0.282.drv
  /nix/store/mkh944zkr9l1l5xp1xrm0hn8ksl3i3bs-openjdk-headless-8u272-b10.drv
  /nix/store/p8xrk8gjnz01ylkywyipdvirbxhi517s-system-path.drv
  /nix/store/20g1p7kyhryx62fal84h2xw92sa1gv18-dbus-1.drv
  /nix/store/bdn1k0mkgipxgjrpx1zj4m24y7lwr45z-unit-dbus.service.drv
  /nix/store/4aj1mrzkbzl6w0af7ifkjsrzks7swcql-user-units.drv
  /nix/store/igsx87vlvi342bqz77frg475hnf382hy-unit-systemd-fsck-.service.drv
  /nix/store/v12k4sdwd5kv0xgaw1m0q3vzfv0jd2dp-unit-polkit.service.drv
  /nix/store/y350bwjjq023la7d16y3my77vgpfzafn-unit-dbus.service.drv
  /nix/store/j2xhk7pz7as7gxr8d9rn7x6krbb8yj4m-system-units.drv
  /nix/store/z4s997amv703wfzc1rh1b77m3brvdwsg-etc.drv
  /nix/store/lff8ysvvyva7phz5ihmdwr347d1jhxrg-nixos-system-unifi-21.05pre-git.drv
  /nix/store/ngq5nh1zsy90f2x0m3hpq6a147p64ix2-morph.drv
building '/nix/store/0gvhf60g0vaxxp27h8va6s6xa5wrg2ay-gtk+3-3.24.27.drv' on 'ssh://builder'...
unpacking sources
unpacking source archive /nix/store/ll1vql2jfm90ydz2b41xnp5fd5vflsqn-gtk+-3.24.27.tar.xz
source root is gtk+-3.24.27
setting SOURCE_DATE_EPOCH to timestamp 1615565640 of file gtk+-3.24.27/win32/vs16/gtk3-version-paths.props
patching sources
applying patch /nix/store/aq2pv5ijchrhhk07lhmcscdjw8babgph-3.0-immodules.cache.patch
patching file gtk/deprecated/gtkrc.c
Hunk #1 succeeded at 774 with fuzz 1.
applying patch /nix/store/f0brcnzizhmn58nw3sdzcdaqgmfqfl1k-Xft-setting-fallback-compute-DPI-properly.patch
patching file gdk/x11/gdkxftdefaults.c
patching script interpreter paths in build-aux/meson/post-install.py demos/gtk-demo/geninclude.py gdk/broadway/gen-c-array.py gdk/gen-gdk-gresources-xml.py gtk/cursor/dnd-copy.png gtk/gen-gtk-gresources-xml.py gtk/gen-rc.py gtk/gentypefuncs.py
build-aux/meson/post-install.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4s0h5aawbap3xhldxhcijvl26751qrjr-python3-3.8.9/bin/python3"
demos/gtk-demo/geninclude.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4s0h5aawbap3xhldxhcijvl26751qrjr-python3-3.8.9/bin/python3"
gdk/broadway/gen-c-array.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4s0h5aawbap3xhldxhcijvl26751qrjr-python3-3.8.9/bin/python3"
gdk/gen-gdk-gresources-xml.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4s0h5aawbap3xhldxhcijvl26751qrjr-python3-3.8.9/bin/python3"
gtk/gen-gtk-gresources-xml.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4s0h5aawbap3xhldxhcijvl26751qrjr-python3-3.8.9/bin/python3"
gtk/gentypefuncs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/4s0h5aawbap3xhldxhcijvl26751qrjr-python3-3.8.9/bin/python3"
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/8yc3p7m880plsm47pv8cvzy4mciyd9k6-gtk+3-3.24.27/lib --libexecdir=/nix/store/8yc3p7m880plsm47pv8cvzy4mciyd9k6-gtk+3-3.24.27/libexec         --bindir=/nix/store/w6pvp17ifapi70qccsrmf1c0024qvmd5-gtk+3-3.24.27-dev/bin --sbindir=/nix/store/w6pvp17ifapi70qccsrmf1c0024qvmd5-gtk+3-3.24.27-dev/sbin         --includedir=/nix/store/w6pvp17ifapi70qccsrmf1c0024qvmd5-gtk+3-3.24.27-dev/include         --mandir=/nix/store/w6pvp17ifapi70qccsrmf1c0024qvmd5-gtk+3-3.24.27-dev/share/man --infodir=/nix/store/w6pvp17ifapi70qccsrmf1c0024qvmd5-gtk+3-3.24.27-dev/share/info         --localedir=/nix/store/8yc3p7m880plsm47pv8cvzy4mciyd9k6-gtk+3-3.24.27/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/8yc3p7m880plsm47pv8cvzy4mciyd9k6-gtk+3-3.24.27 -Dgtk_doc=true -Dtests=false -Dtracker3=true -Dbroadway_backend=true
The Meson build system
Version: 0.57.1
Source dir: /build/gtk+-3.24.27
Build dir: /build/gtk+-3.24.27/build
Build type: native build
Project name: gtk+-3.0
Project version: 3.24.27
C compiler for the host machine: gcc (gcc 10.3.0 "gcc (GCC) 10.3.0")
C linker for the host machine: gcc ld.bfd 2.35.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Has header "crt/externs.h" : NO
Has header "dlfcn.h" : YES
Has header "ftw.h" : YES
Has header "inttypes.h" : YES
Has header "linux/memfd.h" : YES
Has header "linux/input.h" : YES
Has header "dev/evdev/input.h" : NO
Has header "locale.h" : YES
Has header "memory.h" : YES
Has header "stdint.h" : YES
Has header "stdlib.h" : YES
Has header "string.h" : YES
Has header "strings.h" : YES
Has header "sys/mman.h" : YES
Has header "sys/param.h" : YES
Has header "sys/stat.h" : YES
Has header "sys/sysinfo.h" : YES
Has header "sys/systeminfo.h" : NO
Has header "sys/time.h" : YES
Has header "sys/types.h" : YES
Has header "unistd.h" : YES
Library m found: YES
Checking for function "dcgettext" with dependency -lm: YES
Checking for function "getpagesize" with dependency -lm: YES
Checking for function "getresuid" with dependency -lm: YES
Checking for function "lstat" with dependency -lm: YES
Checking for function "mmap" with dependency -lm: YES
Checking for function "nearbyint" with dependency -lm: YES
Checking for function "posix_fallocate" with dependency -lm: YES
Checking for function "_lock_file" with dependency -lm: NO
Checking for function "flockfile" with dependency -lm: YES
Checking for function "mkstemp" with dependency -lm: YES
Checking for function "mallinfo" with dependency -lm: YES
Checking for function "round" with dependency -lm: YES
Checking for function "rint" with dependency -lm: YES
Checking for function "log2" with dependency -lm: YES
Checking for function "exp2" with dependency -lm: YES
Checking for function "sincos" with dependency -lm: YES
Checking for function "trunc" with dependency -lm: YES
Checking for function "localtime_r" with dependency -lm: YES
Checking for function "fmin" with dependency -lm: YES
Header <math.h> has symbol "isinf" : YES
Header <math.h> has symbol "isnan" : YES
Compiler for C supports arguments -fno-strict-aliasing: YES
Compiler for C supports arguments -Wpointer-arith: YES
Compiler for C supports arguments -Wimplicit-function-declaration: YES
Compiler for C supports arguments -Wformat=2: YES
Compiler for C supports arguments -Wformat-security: YES
Compiler for C supports arguments -Wnested-externs: YES
Compiler for C supports arguments -Wold-style-definition: YES
Compiler for C supports arguments -Wundef: YES
Compiler for C supports arguments -Wunused: YES
Compiler for C supports arguments -Wcast-align: YES
Compiler for C supports arguments -Wmissing-noreturn: YES
Compiler for C supports arguments -Wmissing-format-attribute: YES
Compiler for C supports arguments -Wmissing-include-dirs: YES
Compiler for C supports arguments -Wlogical-op: YES
Compiler for C supports arguments -Wignored-qualifiers: YES
Compiler for C supports arguments -Wno-discarded-qualifiers: YES
Compiler for C supports arguments -Werror=implicit: YES
Compiler for C supports arguments -Werror=nonnull: YES
Compiler for C supports arguments -Werror=init-self: YES
Compiler for C supports arguments -Werror=main: YES
Compiler for C supports arguments -Werror=missing-braces: YES
Compiler for C supports arguments -Werror=sequence-point: YES
Compiler for C supports arguments -Werror=return-type: YES
Compiler for C supports arguments -Werror=trigraphs: YES
Compiler for C supports arguments -Werror=array-bounds: YES
Compiler for C supports arguments -Werror=write-strings: YES
Compiler for C supports arguments -Werror=address: YES
Compiler for C supports arguments -Werror=int-to-pointer-cast: YES
Compiler for C supports arguments -Werror=pointer-to-int-cast: YES
Compiler for C supports arguments -Werror=empty-body: YES
Compiler for C supports arguments -Werror=write-strings: YES (cached)
Checking if "-Wl,-Bsymbolic" links: YES
Checking if "-Wl,-z,relro" links: YES
Checking if "-Wl,-z,now" links: YES
Found pkg-config: /nix/store/4014j2i3x45cmqjwaj1rxwd1l64sxlab-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency glib-2.0 found: YES 2.68.2
Run-time dependency gobject-2.0 found: YES 2.68.2
Run-time dependency gio-unix-2.0 found: YES 2.68.2
Run-time dependency gmodule-2.0 found: YES 2.68.2
WARNING: Project targeting '>= 0.48.0' but tried to use feature introduced in '0.53.0': Fallback without variable name.
Run-time dependency cairo found: YES 1.16.0
Run-time dependency cairo-gobject found: YES 1.16.0
Run-time dependency pango found: YES 1.48.4
Run-time dependency fribidi found: YES 1.0.10
Run-time dependency pangoft2 found: YES 1.48.4
Run-time dependency freetype2 found: YES 23.4.17
Run-time dependency pangocairo found: YES 1.48.4
Run-time dependency gdk-pixbuf-2.0 found: YES 2.42.6
Run-time dependency epoxy found: YES 1.5.4
Run-time dependency atk found: YES 2.36.0
Run-time dependency harfbuzz found: YES 2.8.0
Run-time dependency xkbcommon found: YES 1.3.0
Run-time dependency iso-codes found: YES 4.6.0
Run-time dependency tracker-sparql-3.0 found: YES 3.1.1
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency cairo-xlib found: NO (tried pkgconfig)

meson.build:521:97: ERROR: Dependency "cairo-xlib" not found, tried pkgconfig

A full log can be found at /build/gtk+-3.24.27/build/meson-logs/meson-log.txt
builder for '/nix/store/0gvhf60g0vaxxp27h8va6s6xa5wrg2ay-gtk+3-3.24.27.drv' failed with exit code 1
error: build of '/nix/store/0gvhf60g0vaxxp27h8va6s6xa5wrg2ay-gtk+3-3.24.27.drv' on 'ssh://builder' failed: builder for '/nix/store/0gvhf60g0vaxxp27h8va6s6xa5wrg2ay-gtk+3-3.24.27.drv' failed with exit code 1
builder for '/nix/store/0gvhf60g0vaxxp27h8va6s6xa5wrg2ay-gtk+3-3.24.27.drv' failed with exit code 1
cannot build derivation '/nix/store/mijrbfkzsx7gf96im8v3m3skgkbmga1g-adoptopenjdk-hotspot-bin-8.0.282.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mkh944zkr9l1l5xp1xrm0hn8ksl3i3bs-openjdk-headless-8u272-b10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p8xrk8gjnz01ylkywyipdvirbxhi517s-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lff8ysvvyva7phz5ihmdwr347d1jhxrg-nixos-system-unifi-21.05pre-git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ngq5nh1zsy90f2x0m3hpq6a147p64ix2-morph.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ngq5nh1zsy90f2x0m3hpq6a147p64ix2-morph.drv' failed
Error while running `/run/current-system/sw/bin/nix-build /run/user/1000/morph-458507205/morph/eval-machines.nix -A machines --arg networkExpr /home/dminuoso/private/network/network.nix --argstr argsFile /run/user/1000/morph-505644128/morph-args.json --out-link /run/user/1000/morph-505644128/result --option max-jobs 0 ...`: See above.% 
```
`jre_minimal` also fails similarly.
