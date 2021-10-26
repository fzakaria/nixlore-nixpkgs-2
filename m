From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] More GNOME updates
Date: Tue, 26 Oct 2021 13:43:17 +0000
Message-ID: <142731.c951954244@nixpkgs.nixlore.dev>
In-Reply-To: <142731@nixpkgs.nixlore.dev>
References: <142731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142731#issuecomment-951954244
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI (I have no idea what I am doing)

I tried gcc10Stdenv and gcc11Stdenv, both failed with missing gcc intrinsics (x86_64 seems to build with gcc10, while aarch64 uses gcc9).
```
FAILED: src/libvte-2.91.so.0.6600.0 
g++  -o src/libvte-2.91.so.0.6600.0 src/libvte-2.91.so.0.6600.0.p/meson-generated_.._vteresources.c.o src/libvte-2.91.so.0.6600.0.p/meson-generated_.._marshal.c.o src/libvte-2.91.so.0.6600.0.p/meson-generated_.._vte_vtetypebuiltins-gtk3.cc.o src/libvte-2.91.so.0.6600.0.p/debug.cc.o src/libvte-2.91.so.0.6600.0.p/parser.cc.o src/libvte-2.91.so.0.6600.0.p/pty.cc.o src/libvte-2.91.so.0.6600.0.p/vtepty.cc.o src/libvte-2.91.so.0.6600.0.p/regex.cc.o src/libvte-2.91.so.0.6600.0.p/utf8.cc.o src/libvte-2.91.so.0.6600.0.p/bidi.cc.o src/libvte-2.91.so.0.6600.0.p/chunk.cc.o src/libvte-2.91.so.0.6600.0.p/clipboard-gtk.cc.o src/libvte-2.91.so.0.6600.0.p/drawing-cairo.cc.o src/libvte-2.91.so.0.6600.0.p/fonts-pangocairo.cc.o src/libvte-2.91.so.0.6600.0.p/keymap.cc.o src/libvte-2.91.so.0.6600.0.p/minifont.cc.o src/libvte-2.91.so.0.6600.0.p/missing.cc.o src/libvte-2.91.so.0.6600.0.p/reaper.cc.o src/libvte-2.91.so.0.6600.0.p/ring.cc.o src/libvte-2.91.so.0.6600.0.p/ringview.cc.o src/libvte-2.91.so.0.6600.0.p/spawn.cc.o src/libvte-2.91.so.0.6600.0.p/vte.cc.o src/libvte-2.91.so.0.6600.0.p/vtegtk.cc.o src/libvte-2.91.so.0.6600.0.p/vteregex.cc.o src/libvte-2.91.so.0.6600.0.p/vterowdata.cc.o src/libvte-2.91.so.0.6600.0.p/vteseq.cc.o src/libvte-2.91.so.0.6600.0.p/vtespawn.cc.o src/libvte-2.91.so.0.6600.0.p/vtestream.cc.o src/libvte-2.91.so.0.6600.0.p/vtetypes.cc.o src/libvte-2.91.so.0.6600.0.p/vteunistr.cc.o src/libvte-2.91.so.0.6600.0.p/vteutils.cc.o src/libvte-2.91.so.0.6600.0.p/widget.cc.o src/libvte-2.91.so.0.6600.0.p/icu-converter.cc.o src/libvte-2.91.so.0.6600.0.p/icu-decoder.cc.o src/libvte-2.91.so.0.6600.0.p/icu-glue.cc.o src/libvte-2.91.so.0.6600.0.p/systemd.cc.o src/libvte-2.91.so.0.6600.0.p/vteaccess.cc.o -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,--start-group -Wl,-soname,libvte-2.91.so.0 -Wl,-Bsymbolic -Wl,-Bsymbolic-functions /nix/store/f2j13jqiydzh9x8i32x7qr4q7rbf9nw8-glib-2.70.0/lib/libgio-2.0.so /nix/store/f2j13jqiydzh9x8i32x7qr4q7rbf9nw8-glib-2.70.0/lib/libgobject-2.0.so /nix/store/f2j13jqiydzh9x8i32x7qr4q7rbf9nw8-glib-2.70.0/lib/libglib-2.0.so /nix/store/3jsa8rma29i2q7n401lf54bpj2wykcv3-pango-1.48.10/lib/libpango-1.0.so /nix/store/168bv51hxyw04lda1cp19hnxgq6jbhqn-harfbuzz-2.8.2/lib/libharfbuzz.so /nix/store/4xhjmfs6k0j8z5nzla2gc02115rlds07-fribidi-1.0.10/lib/libfribidi.so /nix/store/f4l5a5wxq1ls2qgdy1l0193fvcis6igg-gnutls-3.7.2/lib/libgnutls.so /nix/store/7nqh8yqyzk9mvrnl9qnz5v69dnc92gd5-icu4c-69.1/lib/libicuuc.so /nix/store/7nqh8yqyzk9mvrnl9qnz5v69dnc92gd5-icu4c-69.1/lib/libicudata.so /nix/store/j7cnx27jnw253p614snqw1c1ixjl2w3p-pcre2-10.37/lib/libpcre2-8.so -lm -pthread /nix/store/4qyc0vxbcrcy7scas61wb29wi8v404p0-systemd-249.4/lib/libsystemd.so /nix/store/h3gdlnj633hagpq59zn7lhkfmfclcbb3-zlib-1.2.11/lib/libz.so /nix/store/n3v53cn9lxmgx829hgnkf9i8bpzf8fgv-gtk+3-3.24.30/lib/libgtk-3.so /nix/store/n3v53cn9lxmgx829hgnkf9i8bpzf8fgv-gtk+3-3.24.30/lib/libgdk-3.so /nix/store/3jsa8rma29i2q7n401lf54bpj2wykcv3-pango-1.48.10/lib/libpangocairo-1.0.so /nix/store/r4vsq6j34mczvnvix6fb0dilnz2m5pzw-atk-2.36.0/lib/libatk-1.0.so /nix/store/8wzc3kjh73ihparbmlg6a5l35r79h2g1-cairo-1.16.0/lib/libcairo-gobject.so /nix/store/8wzc3kjh73ihparbmlg6a5l35r79h2g1-cairo-1.16.0/lib/libcairo.so /nix/store/was9lcngzn6sfynyyniiqy9xi4n0jvin-gdk-pixbuf-2.42.6/lib/libgdk_pixbuf-2.0.so -L/nix/store/f2j13jqiydzh9x8i32x7qr4q7rbf9nw8-glib-2.70.0/lib -L/nix/store/n3v53cn9lxmgx829hgnkf9i8bpzf8fgv-gtk+3-3.24.30/lib -L/nix/store/r4vsq6j34mczvnvix6fb0dilnz2m5pzw-atk-2.36.0/lib -L/nix/store/8wzc3kjh73ihparbmlg6a5l35r79h2g1-cairo-1.16.0/lib -L/nix/store/was9lcngzn6sfynyyniiqy9xi4n0jvin-gdk-pixbuf-2.42.6/lib -L/nix/store/3jsa8rma29i2q7n401lf54bpj2wykcv3-pango-1.48.10/lib -L/nix/store/168bv51hxyw04lda1cp19hnxgq6jbhqn-harfbuzz-2.8.2/lib -lz -Wl,--end-group
/nix/store/10avvfvwvzj4y0z6zxij2qnz5pgqprg5-binutils-2.35.1/bin/ld: src/libvte-2.91.so.0.6600.0.p/clipboard-gtk.cc.o: in function `vte::platform::Clipboard::offer_data(vte::platform::ClipboardFormat, std::optional<std::basic_string_view<char, std::char_traits<char> > > (vte::platform::Widget::*)(vte::platform::Clipboard const&, vte::platform::ClipboardFormat), void (vte::platform::Widget::*)(vte::platform::Clipboard const&))':
clipboard-gtk.cc:(.text+0x64): undefined reference to `__aarch64_cas4_acq_rel'
/nix/store/10avvfvwvzj4y0z6zxij2qnz5pgqprg5-binutils-2.35.1/bin/ld: clipboard-gtk.cc:(.text+0x1a4): undefined reference to `__aarch64_ldadd4_acq_rel'
/nix/store/10avvfvwvzj4y0z6zxij2qnz5pgqprg5-binutils-2.35.1/bin/ld: clipboard-gtk.cc:(.text+0x1b4): undefined reference to `__aarch64_ldadd4_acq_rel'
```
might be somehow wrong libs selected https://gcc.gnu.org/bugzilla/show_bug.cgi?id=96845

clang12Stdenv is probably not an acceptable solution, but does build
```
+  vte = callPackage ../development/libraries/vte {
+    stdenv = if stdenv.targetPlatform.isAarch64 then clang12Stdenv else stdenv;
+  };
```
