From: "jkachmar" <git@jkachmar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncurses: termlib & versioned symbols
Date: Tue, 15 Jun 2021 20:36:14 +0000
Message-ID: <126991.patch.4177b2d3e9a0@nixpkgs.nixlore.dev>
In-Reply-To: <126991@nixpkgs.nixlore.dev>
References: <126991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126991/commits/4177b2d3e9a0e8a46cd31f2f839b97b496c30b4b
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/ncurses/default.nix | 59 ++++++++++---------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index dd1eea632e18..6201b2af7c6c 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -3,6 +3,7 @@
 , abiVersion ? "6"
 , mouseSupport ? false
 , unicode ? true
+, symversion ? true
 , enableStatic ? stdenv.hostPlatform.isStatic
 , enableShared ? !enableStatic
 , withCxx ? !stdenv.hostPlatform.useAndroidPrebuilt
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
     "--enable-symlinks"
     "--with-manpage-format=normal"
     "--disable-stripping"
+    "--with-termlib"
   ] ++ lib.optional unicode "--enable-widec"
     ++ lib.optional (!withCxx) "--without-cxx"
     ++ lib.optional (abiVersion == "5") "--with-abi-version=5"
@@ -68,6 +70,7 @@ stdenv.mkDerivation rec {
       "--bindir=$dev/bin"
       "--mandir=$man/share/man"
       "--with-pkg-config-libdir=$PKG_CONFIG_LIBDIR"
+      ${lib.optionalString symversion "--with-versioned-symbols=$PWD/package/ncursestw.map"}
     )
   ''
   + lib.optionalString stdenv.isSunOS ''
@@ -92,57 +95,58 @@ stdenv.mkDerivation rec {
     libs="$(ls $dev/lib/pkgconfig | tr ' ' '\n' | sed "s,\(.*\)$suffix\.pc,\1,g")"
     suffixes="$(echo "$suffix" | awk '{for (i=1; i < length($0); i++) {x=substr($0, i+1, length($0)-i); print x}}')"
 
-    # Get the path to the config util
+    # Get the path to the config util.
     cfg=$(basename $dev/bin/ncurses*-config)
 
-    # symlink the full suffixed include directory
+    # Symlink the full suffixed include directory.
     ln -svf . $dev/include/ncurses$suffix
 
+    for dylibtype in so; do
+      if [ -e "$out/lib/libncurses$suffix.$dylibtype" ]; then
+        # Create linker script for -lncurses to pull in -ltinfo
+        rm $out/lib/libncurses$suffix.$dylibtype
+        echo "INPUT(libncurses$suffix.${abiVersion-extension} -ltinfo$suffix)" > $out/lib/libncurses$suffix.$dylibtype
+      fi
+    done
+
     for newsuffix in $suffixes ""; do
       # Create a non-abi versioned config util links
       ln -svf $cfg $dev/bin/ncurses$newsuffix-config
-
       # Allow for end users who #include <ncurses?w/*.h>
       ln -svf . $dev/include/ncurses$newsuffix
-
       for library in $libs; do
-        for dylibtype in so dll dylib; do
+        for dylibtype in so; do
+          if [ -e "$out/lib/lib$library$suffix.$dylibtype" ]; then
+            echo "INPUT(-l$library$suffix)" > $out/lib/lib$library$newsuffix.$dylibtype
+          fi
+        done
+        for dylibtype in dll dylib; do
           if [ -e "$out/lib/lib''${library}$suffix.$dylibtype" ]; then
             ln -svf lib''${library}$suffix.$dylibtype $out/lib/lib$library$newsuffix.$dylibtype
             ln -svf lib''${library}$suffix.${abiVersion-extension} $out/lib/lib$library$newsuffix.${abiVersion-extension}
-            if [ "ncurses" = "$library" ]
-            then
-              # make libtinfo symlinks
-              ln -svf lib''${library}$suffix.$dylibtype $out/lib/libtinfo$newsuffix.$dylibtype
-              ln -svf lib''${library}$suffix.${abiVersion-extension} $out/lib/libtinfo$newsuffix.${abiVersion-extension}
-            fi
           fi
         done
         for statictype in a dll.a la; do
           if [ -e "$out/lib/lib''${library}$suffix.$statictype" ]; then
             ln -svf lib''${library}$suffix.$statictype $out/lib/lib$library$newsuffix.$statictype
-            if [ "ncurses" = "$library" ]
-            then
-              # make libtinfo symlinks
-              ln -svf lib''${library}$suffix.$statictype $out/lib/libtinfo$newsuffix.$statictype
-            fi
           fi
         done
         ln -svf ''${library}$suffix.pc $dev/lib/pkgconfig/$library$newsuffix.pc
       done
     done
 
-    # move some utilities to $bin
-    # these programs are used at runtime and don't really belong in $dev
-    moveToOutput "bin/clear" "$out"
-    moveToOutput "bin/reset" "$out"
-    moveToOutput "bin/tabs" "$out"
-    moveToOutput "bin/tic" "$out"
-    moveToOutput "bin/tput" "$out"
-    moveToOutput "bin/tset" "$out"
-    moveToOutput "bin/captoinfo" "$out"
-    moveToOutput "bin/infotocap" "$out"
-    moveToOutput "bin/infocmp" "$out"
+    # Move some utilities to '$bin'.
+    #
+    # These programs are used at runtime and don't really belong in '$dev'.
+    moveToOutput 'bin/clear'     "$out"
+    moveToOutput 'bin/reset'     "$out"
+    moveToOutput 'bin/tabs'      "$out"
+    moveToOutput 'bin/tic'       "$out"
+    moveToOutput 'bin/tput'      "$out"
+    moveToOutput 'bin/tset'      "$out"
+    moveToOutput 'bin/captoinfo' "$out"
+    moveToOutput 'bin/infotocap' "$out"
+    moveToOutput 'bin/infocmp'   "$out"
   '';
 
   preFixup = lib.optionalString (!stdenv.hostPlatform.isCygwin && !enableStatic) ''
@@ -158,7 +162,6 @@ stdenv.mkDerivation rec {
       format, supports pads and color and multiple highlights and
       forms characters and function-key mapping, and has all the other
       SYSV-curses enhancements over BSD Curses.
-
       The ncurses code was developed under GNU/Linux.  It has been in
       use for some time with OpenBSD as the system curses library, and
       on FreeBSD and NetBSD as an external package.  It should port
