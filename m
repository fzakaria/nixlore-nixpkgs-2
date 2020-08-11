From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncurses: Enable --with-termlib
Date: Tue, 11 Aug 2020 05:59:08 +0000
Message-ID: <95141.patch.80c428508962@nixpkgs.nixlore.dev>
In-Reply-To: <95141@nixpkgs.nixlore.dev>
References: <95141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95141/commits/80c428508962fdbfa84ca44d2baddbb54be2f23f
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 .../development/libraries/ncurses/default.nix | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 0e75bfbd5b51..1c02ff115227 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     "--enable-symlinks"
     "--with-manpage-format=normal"
     "--disable-stripping"
+    "--with-termlib"
   ] ++ lib.optional unicode "--enable-widec"
     ++ lib.optional (!withCxx) "--without-cxx"
     ++ lib.optional (abiVersion == "5") "--with-abi-version=5"
@@ -97,6 +98,14 @@ stdenv.mkDerivation rec {
     # symlink the full suffixed include directory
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
@@ -105,26 +114,20 @@ stdenv.mkDerivation rec {
       ln -svf . $dev/include/ncurses$newsuffix
 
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
