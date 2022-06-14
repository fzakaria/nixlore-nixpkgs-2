From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Tue, 14 Jun 2022 19:19:16 +0000
Message-ID: <177538.rc897237461@nixpkgs.nixlore.dev>
In-Reply-To: <177538.rc896039444@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.rc896039444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r897237461
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/atk/default.nix b/pkgs/development/libraries/atk/default.nix
> @@ -39,15 +39,13 @@ stdenv.mkDerivation rec {
>      fixDarwinDylibNames
>    ];
>  
> +  buildInputs = [ gobject-introspection ];

EDIT: got it working without the meson patch

i applied

```diff
diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index f62bb22314d..b46f918b9c3 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -71,6 +71,11 @@ python3.pkgs.buildPythonApplication rec {
     ./fix-gtkdoc-when-using-multiple-apple-frameworks.patch
   ];
 
+  postPatch = ''
+    substituteInPlace mesonbuild/modules/gnome.py \
+      --replace "(state, 'gobject-introspection-1.0')" "(state, 'gobject-introspection-1.0', native = True)"
+  '';
+
   setupHook = ./setup-hook.sh;
 
   # Meson included tests since 0.45, however they fail in Nixpkgs because they
```

to meson because of some projects using the wrong gi when build == host != target and gobject-introspection was in buildInputs

that fixed them

gobject-introspection still has to be in buildInputs

otherwise

```
json-glib-aarch64-unknown-linux-gnu> FAILED: json-glib/Json-1.0.gir
json-glib-aarch64-unknown-linux-gnu> /nix/store/1idf29h8a199ri6qzplmqg72gnhilc1h-gobject-introspection-wrapped-1.72.0-dev/bin/g-ir-scanner --no-libtool --namespace=Json --nsversion=1.0 --warn-all --output json-glib/Json-1.0.gir --c-include=json-glib/json-glib.h --quiet --warn-all -DJSON_COMPILATION -I/build/json-glib-1.6.6/json-glib -I/build/json-glib-1.6.6/build/json-glib -I/build/json-glib-1.6.6/. -I/build/json-glib-1.6.6/build/. --filelist=/build/json-glib-1.6.6/build/json-glib/libjson-glib-1.0.so.0.600.6.p/Json_1.0_gir_filelist --include=GObject-2.0 --include=Gio-2.0 --symbol-prefix=json --identifier-prefix=Json --pkg-export=json-glib-1.0 --cflags-begin -I/build/json-glib-1.6.6/. -I/build/json-glib-1.6.6/build/. -I/nix/store/5gnb26000kk7jvmb47rdlnq3chgygbbl-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include -I/nix/store/5gnb26000kk7jvmb47rdlnq3chgygbbl-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include/glib-2.0 -I/nix/store/0wx8v8cbx4a6bbm104326w4w1xwhr4fk-glib-aarch64-unknown-linux-gnu-2.72.3/lib/glib-2.0/include -I/nix/store/n7v6adpih67vawkkcahvrafagxa0ymyd-glib-2.72.3-dev/include -I/nix/store/n7v6adpih67vawkkcahvrafagxa0ymyd-glib-2.72.3-dev/include/glib-2.0 -I/nix/store/hwl3jk6i8gjlv7q7rg3ycyhqvlyjp65k-glib-2.72.3/lib/glib-2.0/include -I/nix/store/1idf29h8a199ri6qzplmqg72gnhilc1h-gobject-introspection-wrapped-1.72.0-dev/include/gobject-introspection-1.0 --cflags-end --add-include-path=/nix/store/1idf29h8a199ri6qzplmqg72gnhilc1h-gobject-introspection-wrapped-1.72.0-dev/share/gir-1.0 -L/build/json-glib-1.6.6/build/json-glib --library json-glib-1.0 -L/nix/store/0wx8v8cbx4a6bbm104326w4w1xwhr4fk-glib-aarch64-unknown-linux-gnu-2.72.3/lib --extra-library=gio-2.0 --extra-library=gobject-2.0 --extra-library=glib-2.0 -L/nix/store/hwl3jk6i8gjlv7q7rg3ycyhqvlyjp65k-glib-2.72.3/lib -L/nix/store/rrvhkb531nq1ivfikbx8xfp9i7f6hw6g-gobject-introspection-wrapped-1.72.0/lib --extra-library=girepository-1.0 --sources-top-dirs /build/json-glib-1.6.6/subprojects/ --sources-top-dirs /build/json-glib-1.6.6/build/subprojects/ --warn-error
json-glib-aarch64-unknown-linux-gnu> /nix/store/x9sh05g0rnnw9nndxxvr4pai3lnwsaby-aarch64-unknown-linux-gnu-binutils-2.38/bin/aarch64-unknown-linux-gnu-ld: skipping incompatible /nix/store/rrvhkb531nq1ivfikbx8xfp9i7f6hw6g-gobject-introspection-wrapped-1.72.0/lib/libgirepository-1.0.so when searching for -lgirepository-1.0
json-glib-aarch64-unknown-linux-gnu> /nix/store/x9sh05g0rnnw9nndxxvr4pai3lnwsaby-aarch64-unknown-linux-gnu-binutils-2.38/bin/aarch64-unknown-linux-gnu-ld: cannot find -lgirepository-1.0: No such file or directory
json-glib-aarch64-unknown-linux-gnu> /nix/store/x9sh05g0rnnw9nndxxvr4pai3lnwsaby-aarch64-unknown-linux-gnu-binutils-2.38/bin/aarch64-unknown-linux-gnu-ld: skipping incompatible /nix/store/rrvhkb531nq1ivfikbx8xfp9i7f6hw6g-gobject-introspection-wrapped-1.72.0/lib/libgirepository-1.0.so when searching for -lgirepository-1.0
json-glib-aarch64-unknown-linux-gnu> collect2: error: ld returned 1 exit status
json-glib-aarch64-unknown-linux-gnu> linking of temporary binary failed: Command '['aarch64-unknown-linux-gnu-gcc', '-o', '/build/json-glib-1.6.6/build/tmp-introspectvcg8jasa/Json-1.0', '/build/json-glib-1.6.6/build/tmp-introspectvcg8jasa/Json-1.0.o', '-L.', '-Wl,-rpath,.', '-Wl,--no-as-needed', '-L/build/json-glib-1.6.6/build/json-glib', '-Wl,-rpath,/build/json-glib-1.6.6/build/json-glib', '-L/nix/store/0wx8v8cbx4a6bbm104326w4w1xwhr4fk-glib-aarch64-unknown-linux-gnu-2.72.3/lib', '-Wl,-rpath,/nix/store/0wx8v8cbx4a6bbm104326w4w1xwhr4fk-glib-aarch64-unknown-linux-gnu-2.72.3/lib', '-L/nix/store/hwl3jk6i8gjlv7q7rg3ycyhqvlyjp65k-glib-2.72.3/lib', '-Wl,-rpath,/nix/store/hwl3jk6i8gjlv7q7rg3ycyhqvlyjp65k-glib-2.72.3/lib', '-L/nix/store/rrvhkb531nq1ivfikbx8xfp9i7f6hw6g-gobject-introspection-wrapped-1.72.0/lib', '-Wl,-rpath,/nix/store/rrvhkb531nq1ivfikbx8xfp9i7f6hw6g-gobject-introspection-wrapped-1.72.0/lib', '-ljson-glib-1.0', '-lgio-2.0', '-lgobject-2.0', '-lglib-2.0', '-lgirepository-1.0', '-L/nix/store/0wx8v8cbx4a6bbm104326w4w1xwhr4fk-glib-aarch64-unknown-linux-gnu-2.72.3/lib', '-lgio-2.0', '-lgobject-2.0', '-Wl,--export-dynamic', '-lgmodule-2.0', '-pthread', '-lglib-2.0']' returned non-zero exit status 1.
```

when gi is in buildInputs

```
⋮ 245│/nix/store/s9m5ww62bsyx0jzylndxicvkmdn7x5bj-aarch64-unknown-linux-gnu-binutils-2.38/bin/aarch64-unknown-linux-gnu-ld: skipping incompatibl
e /nix/store/c79djpxhga419drlbf6v850pvpjfqsgl-gobject-introspection-wrapped-1.72.0/lib/libgirepository-1.0.so when searching for -lgirepository-1.0
```

pkg-config also has to be in depsBuildBuild
