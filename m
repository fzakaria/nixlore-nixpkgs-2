From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dino fails to build on aarch64-darwin
Date: Wed, 01 Feb 2023 01:10:51 +0000
Message-ID: <213828.c1411300149@nixpkgs.nixlore.dev>
In-Reply-To: <213828@nixpkgs.nixlore.dev>
References: <213828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213828#issuecomment-1411300149
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A dirty hack:
> > ```
> >   NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-lgpg-error";
> > ```
> 
> Can you provide more context for this? (I'm not sure of the intent.)

In the provided build log:

```
[849/857] Linking C shared library plugins/openpgp.dylib
FAILED: plugins/openpgp.dylib 
: && /nix/store/bwscr98440mhhlg556fqhp5ll2fxnfic-clang-wrapper-11.1.0/bin/clang -fdiagnostics-color -Wall -Wextra -Werror=format-security -Wno-duplicate-decl-specifier -fno-omit-frame-pointer -g -O3 -DNDEBUG  -dynamiclib -Wl,-headerpad_max_install_names  -o plugins/openpgp.dylib -install_name @rpath/openpgp.dylib plugins/openpgp/CMakeFiles/openpgp.dir/src/file_transfer/file_decryptor.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/file_transfer/file_encryptor.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/account_settings_entry.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/account_settings_widget.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/contact_details_provider.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/database.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/encryption_list_entry.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/manager.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/plugin.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/register_plugin.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/stream_flag.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/stream_module.c.o plugins/openpgp/CMakeFiles/openpgp.dir/src/util.c.o plugins/openpgp/CMakeFiles/openpgp.dir/resources/resources.c.o  -Wl,-rpath,/tmp/nix-build-dino-0.3.1.drv-0/source/build  libdino.0.0.dylib  plugins/gpgme-vala/libgpgme-vala.a  libxmpp-vala.0.1.dylib  /nix/store/civ9n1ja12x3npvi3g00yhlmvr5qab5d-icu4c-72.1/lib/libicuuc.dylib  /nix/store/civ9n1ja12x3npvi3g00yhlmvr5qab5d-icu4c-72.1/lib/libicudata.dylib  libqlite.0.1.dylib  /nix/store/11qwahzi3ydd0jknck2pf3q6kqn8s77q-sqlite-3.40.1/lib/libsqlite3.dylib  -lm  /nix/store/kxpk4w9rband33wmykilwq5qa0l9wwjn-gpgme-1.18.0/lib/libgpgme.dylib  /nix/store/7mmnygq9fh2nahxvanvrb224r8j9x3di-libgee-0.20.6/lib/libgee-0.8.dylib  /nix/store/9q3ad0i1fdc5cflpbk4hdb5x7m4kc9v2-glib-2.74.3/lib/libgmodule-2.0.dylib  /nix/store/phyzpb3z28xvxwlz3ww1ny21bw5ml6hx-gtk+3-3.24.35/lib/libgtk-3.dylib  /nix/store/phyzpb3z28xvxwlz3ww1ny21bw5ml6hx-gtk+3-3.24.35/lib/libgdk-3.dylib  /nix/store/55q3bji3rx9w4993hnb5rhiiv6gi88jn-zlib-1.2.13/lib/libz.dylib  /nix/store/gxlpsrfpnp0ki5i94glqbl5gz3w6xmc6-pango-1.50.12/lib/libpangocairo-1.0.dylib  /nix/store/gxlpsrfpnp0ki5i94glqbl5gz3w6xmc6-pango-1.50.12/lib/libpango-1.0.dylib  /nix/store/51463hr66m50fk96yk1nqdf8fzmjpl05-harfbuzz-6.0.0/lib/libharfbuzz.dylib  /nix/store/fny44qp6w28wgvdlqw1vycn2knmcwing-at-spi2-core-2.46.0/lib/libatk-1.0.dylib  /nix/store/8kq5m3j1nqf1118ll5lprggmc2rg37xx-cairo-1.16.0/lib/libcairo-gobject.dylib  /nix/store/8kq5m3j1nqf1118ll5lprggmc2rg37xx-cairo-1.16.0/lib/libcairo.dylib  /nix/store/zap6rc795kc0fm8dlzw4xns9aj1as1i3-gdk-pixbuf-2.42.10/lib/libgdk_pixbuf-2.0.dylib  /nix/store/9q3ad0i1fdc5cflpbk4hdb5x7m4kc9v2-glib-2.74.3/lib/libgio-2.0.dylib  /nix/store/9q3ad0i1fdc5cflpbk4hdb5x7m4kc9v2-glib-2.74.3/lib/libgobject-2.0.dylib  /nix/store/9q3ad0i1fdc5cflpbk4hdb5x7m4kc9v2-glib-2.74.3/lib/libglib-2.0.dylib && :
Undefined symbols for architecture arm64:
  "_gpg_strerror", referenced from:
      _gpg_helper_encrypt_armor in libgpgme-vala.a(gpgme_helper.c.o)
      _gpgme_op_encrypt_ in libgpgme-vala.a(gpgme_helper.c.o)
      _gpg_helper_encrypt_file in libgpgme-vala.a(gpgme_helper.c.o)
      _gpg_helper_decrypt in libgpgme-vala.a(gpgme_helper.c.o)
      _gpgme_op_decrypt_ in libgpgme-vala.a(gpgme_helper.c.o)
      _gpg_helper_decrypt_data in libgpgme-vala.a(gpgme_helper.c.o)
      _gpg_helper_sign in libgpgme-vala.a(gpgme_helper.c.o)
      ...
ld: symbol(s) not found for architecture arm64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
