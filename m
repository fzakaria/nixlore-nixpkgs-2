From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unpack-bootstrap-tools.sh: use patchelf to undo nuke-refs and nothing else
Date: Sat, 26 Feb 2022 06:18:19 +0000
Message-ID: <161925.patch.8d4ba1e16408@nixpkgs.nixlore.dev>
In-Reply-To: <161925@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925/commits/8d4ba1e164089b6e2cadf88518f3b3143f013c2f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current unpack-bootstrap-tools.sh wields patchelf selectively,
guided by unexplained criteria.  Specifically, it applies

patchelf --set-interpreter to:

  $out/bin/* $out/libexec/gcc/*/*/* (except */liblto*)

and patchelf --set-interpreter --set-rpath to:

  $out/lib/librt-*.so $out/lib/libpcre*

The provenance of these lists is unclear.  Some libraries which never
had an rpath to begin with (like librt.so) are given an rpath by this
script, while other libraries (like libbz2.so) are left with dangling
/nix/store/eeee...'s.

This makes it very difficult to troubleshoot the behavior of the
bootstrap-tools unpacker when porting to new platforms, where it is
likely the case that patchelf is being debugged concurrently with
nixpkgs.

This commit changes unpack-bootstrap-tools.sh to use patchelf *only*
to replace /nix/store/eeee... references created by nuke-refs, and to
replace *all* such references except where an exception is clearly
described and explained.  Currently there are two such exceptions:

  1. libgcc_s.so is exempted because its rpath leaks into the final
     stdenv, so we cannot patchelf its rpath without creating a
     fordbidden stdenv-final->bootstrap-tools requisite.

  2. libpthread.so and libc.so are exempted from --set-interpreter
     because the ELF interpreter of these files does not matter (they
     are libraries, not executable programs, and unlike ld.so they are
     not meant to play both roles), and because an unresolved bug in
     patchelf causes corruption if it is used to set the interpreter
     here:

     https://github.com/NixOS/patchelf/issues/368

Making sure to patchelf away all of the nuke-refs'd paths will make
the bootstrapping process more robust and less fragile in general.  In
particular, it will prevent situations like #169746 where the only
thing preventing a bug from manifesting was the fact that the
arbitrary choice of which libraries to patchelf had been made in a
particular way.  Situations like that make things more fragile,
because now the particular choice which used to be arbitrary has
become mandatory, and neither that requirement nor the reason for it
is documented anywhere.

This commit requires #169746 (which is included in this PR) in order
to pass CI.
---
 .../scripts/unpack-bootstrap-tools.sh         | 46 ++++++++++++-------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
index b79c22478eed..e8103078183a 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
+++ b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
@@ -8,32 +8,44 @@ echo Patching the bootstrap tools...
 
 if test -f $out/lib/ld.so.?; then
    # MIPS case
-   LD_BINARY=$out/lib/ld.so.?
+   LD_BINARY=lib/ld.so.?
 elif test -f $out/lib/ld64.so.?; then
    # ppc64(le)
-   LD_BINARY=$out/lib/ld64.so.?
+   LD_BINARY=lib/ld64.so.?
 else
    # i686, x86_64 and armv5tel
-   LD_BINARY=$out/lib/ld-*so.?
+   LD_BINARY=lib/ld-*so.?
 fi
 
-# On x86_64, ld-linux-x86-64.so.2 barfs on patchelf'ed programs.  So
-# use a copy of patchelf.
-LD_LIBRARY_PATH=$out/lib $LD_BINARY $out/bin/cp $out/bin/patchelf .
+# make a copy of patchelf and lib so we don't try patchelf'ing
+# patchelf itself, or a library that patchelf itself links against --
+# this may cause segfaults due to lazy loading of binary images
+LD_LIBRARY_PATH=$out/lib $out/$LD_BINARY $out/bin/cp -r $out/lib $out/bin/patchelf .
 
-for i in $out/bin/* $out/libexec/gcc/*/*/*; do
-    if [ -L "$i" ]; then continue; fi
-    if [ -z "${i##*/liblto*}" ]; then continue; fi
-    echo patching "$i"
-    LD_LIBRARY_PATH=$out/lib $LD_BINARY \
-        ./patchelf --set-interpreter $LD_BINARY --set-rpath $out/lib --force-rpath "$i"
-done
+export LD_LIBRARY_PATH=lib
+for i in $($LD_BINARY $out/bin/find $out -type f -executable); do
+
+    interp=$($LD_BINARY ./patchelf --print-interpreter $i 2>/dev/null || echo)
+
+    # patchelf --set-interpreter only if a nuke-ref'd interpreter is found
+    if [ -n "${interp}" ] && [ -z "${interp##/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-*/lib*/*}" ] &&
+       # do not --set-interprerter libpthread.so or libc.so due to patchelf bug 368:
+       [ -n "${i##*/lib*/libpthread*.so}" ] && [ -n "${i##*/lib*/libc*.so}" ]; then
+      echo patching interpreter of "$i"
+      $LD_BINARY ./patchelf --set-interpreter $out/$LD_BINARY "$i"
+    fi
+
+    rpath=$($LD_BINARY ./patchelf --print-rpath $i 2>/dev/null || echo)
 
-for i in $out/lib/librt-*.so $out/lib/libpcre* $out/lib/libpthread-*.so; do
-    if [ -L "$i" ]; then continue; fi
-    echo patching "$i"
-    $out/bin/patchelf --set-rpath $out/lib --force-rpath "$i"
+    # patchelf --set-rpath only if a nuke-ref'd rpath is found
+    if [ -n "${rpath}" ] && [ -z "${rpath##/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-*}" ] &&
+       # do not use patchelf --set-rpath on libgcc_s.so.1, because its rpath leaks into stdenv-final
+       [ -n "${i##*/lib*/libgcc_s.so.*}" ]; then
+      echo patching rpath of "$i"
+      $LD_BINARY ./patchelf --set-rpath $out/lib --force-rpath "$i"
+    fi
 done
+export LD_LIBRARY_PATH=
 
 export PATH=$out/bin
 
