From: "Hx0S" <42845381+Hx0S@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Adding Darwin support for barcode package
Date: Thu, 26 Nov 2020 18:34:13 +0000
Message-ID: <105060.patch.7c2643c71a66@nixpkgs.nixlore.dev>
In-Reply-To: <105060@nixpkgs.nixlore.dev>
References: <105060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105060/commits/7c2643c71a660f2113ec2c9e9172a942c8201729
X-GitHub-Login: Hx0S
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/barcode/default.nix       |  4 +++-
 .../graphics/barcode/patches/darwin.patch     | 22 +++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/graphics/barcode/patches/darwin.patch

diff --git a/pkgs/tools/graphics/barcode/default.nix b/pkgs/tools/graphics/barcode/default.nix
index 48558d022597..cc2c760dd5ef 100644
--- a/pkgs/tools/graphics/barcode/default.nix
+++ b/pkgs/tools/graphics/barcode/default.nix
@@ -13,10 +13,12 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "GNU barcode generator";
     maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux; # Maybe other non-darwin Unix
+    platforms = platforms.unix; # Maybe other non-darwin Unix
     downloadPage = "https://ftp.gnu.org/gnu/barcode/";
     updateWalker = true;
     homepage = "https://www.gnu.org/software/barcode/";
     license = licenses.gpl3;
   };
+  configureFlags = stdenv.lib.optional stdenv.isDarwin "ac_cv_func_calloc_0_nonnull=yes" ;
+  patches = stdenv.lib.optional stdenv.isDarwin [ ./patches/darwin.patch ];
 }
diff --git a/pkgs/tools/graphics/barcode/patches/darwin.patch b/pkgs/tools/graphics/barcode/patches/darwin.patch
new file mode 100644
index 000000000000..6d915a9283c5
--- /dev/null
+++ b/pkgs/tools/graphics/barcode/patches/darwin.patch
@@ -0,0 +1,22 @@
+diff -bur barcode-original/barcode.h barcode-new/barcode.h
+--- barcode-original/barcode.h  2013-03-29 16:51:07.000000000 -0500
++++ barcode-new/barcode.h       2015-08-16 16:06:23.000000000 -0500
+@@ -123,6 +123,6 @@
+ }
+ #endif
+
+-int streaming;
++extern int streaming;
+
+ #endif /* _BARCODE_H_ */
+diff -bur barcode-original/pcl.c barcode-new/pcl.c
+--- barcode-original/pcl.c      2013-03-29 17:23:31.000000000 -0500
++++ barcode-new/pcl.c   2015-08-16 16:07:06.000000000 -0500
+@@ -29,6 +29,7 @@
+
+ #define SHRINK_AMOUNT 0.15  /* shrink the bars to account for ink spreading */
+
++int streaming;
+
+ /*
+  * How do the "partial" and "textinfo" strings work? See file "ps.c"
