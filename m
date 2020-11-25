From: "Ivar" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] bsdiff: cleanup
Date: Wed, 25 Nov 2020 03:08:28 +0000
Message-ID: <104849.patch.763d3e827aea@nixpkgs.nixlore.dev>
In-Reply-To: <104849@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849/commits/763d3e827aea7d48b96817ce787f289ceba1c333
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/bsdiff/default.nix     | 20 ++++++++-----------
 .../compression/bsdiff/include-systypes.patch | 12 -----------
 2 files changed, 8 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/tools/compression/bsdiff/include-systypes.patch

diff --git a/pkgs/tools/compression/bsdiff/default.nix b/pkgs/tools/compression/bsdiff/default.nix
index a5b527d70b7f..e05d32d740c8 100644
--- a/pkgs/tools/compression/bsdiff/default.nix
+++ b/pkgs/tools/compression/bsdiff/default.nix
@@ -5,12 +5,11 @@ stdenv.mkDerivation rec {
   version = "4.3";
 
   src = fetchurl {
-    url    = "https://www.daemonology.net/bsdiff/${pname}-${version}.tar.gz";
+    url = "https://www.daemonology.net/bsdiff/${pname}-${version}.tar.gz";
     sha256 = "0j2zm3z271x5aw63mwhr3vymzn45p2vvrlrpm9cz2nywna41b0hq";
   };
 
   buildInputs = [ bzip2 ];
-  patches = [ ./include-systypes.patch ];
 
   buildPhase = ''
     $CC -O3 -lbz2 bspatch.c -o bspatch
@@ -20,18 +19,15 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin
     mkdir -p $out/share/man/man1
-
-    cp bsdiff    $out/bin
-    cp bspatch   $out/bin
-    cp bsdiff.1  $out/share/man/man1
-    cp bspatch.1 $out/share/man/man1
+    cp {bsdiff,bspatch} $out/bin
+    cp {bsdiff.1,bspatch.1} $out/share/man/man1
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "An efficient binary diff/patch tool";
-    homepage    = "http://www.daemonology.net/bsdiff";
-    license     = stdenv.lib.licenses.bsd2;
-    platforms   = stdenv.lib.platforms.unix;
-    maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
+    homepage = "http://www.daemonology.net/bsdiff";
+    license = licenses.bsd2;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.thoughtpolice ];
   };
 }
diff --git a/pkgs/tools/compression/bsdiff/include-systypes.patch b/pkgs/tools/compression/bsdiff/include-systypes.patch
deleted file mode 100644
index d070a8bb0f85..000000000000
--- a/pkgs/tools/compression/bsdiff/include-systypes.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/bspatch.c b/bspatch.c
-index 643c60b..543379c 100644
---- a/bspatch.c
-+++ b/bspatch.c
-@@ -28,6 +28,7 @@
- __FBSDID("$FreeBSD: src/usr.bin/bsdiff/bspatch/bspatch.c,v 1.1 2005/08/06 01:59:06 cperciva Exp $");
- #endif
- 
-+#include <sys/types.h>
- #include <bzlib.h>
- #include <stdlib.h>
- #include <stdio.h>
