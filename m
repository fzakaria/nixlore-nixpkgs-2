From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] freetype: patch CVE-2020-15999
Date: Wed, 04 Nov 2020 23:07:39 +0000
Message-ID: <102837.patch.259b0ce0f7b1@nixpkgs.nixlore.dev>
In-Reply-To: <102837@nixpkgs.nixlore.dev>
References: <102837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102837/commits/259b0ce0f7b1c27cedcd1f2af1d9881c8360fe2c
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't backport https://github.com/NixOS/nixpkgs/pull/101199 as it
would break freetype API, but this patch should fix the issue.
---
 .../libraries/freetype/CVE-2020-15999.patch   | 44 +++++++++++++++++++
 .../libraries/freetype/default.nix            |  1 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/libraries/freetype/CVE-2020-15999.patch

diff --git a/pkgs/development/libraries/freetype/CVE-2020-15999.patch b/pkgs/development/libraries/freetype/CVE-2020-15999.patch
new file mode 100644
index 000000000000..a78397980560
--- /dev/null
+++ b/pkgs/development/libraries/freetype/CVE-2020-15999.patch
@@ -0,0 +1,44 @@
+commit 9128f4fccd4f40e414ac9d7d66ae4260a47b0078
+Author: Werner Lemberg <wl@gnu.org>
+Date:   Mon Oct 19 23:45:28 2020 +0200
+
+    [sfnt] Fix heap buffer overflow (#59308).
+    
+    This is CVE-2020-15999.
+    
+    * src/sfnt/pngshim.c (Load_SBit_Png): Test bitmap size earlier.
+    
+    (cherry picked from commit a3bab162b2ae616074c8877a04556932998aeacd)
+
+diff --git a/src/sfnt/pngshim.c b/src/sfnt/pngshim.c
+index 523b30a74..550210881 100644
+--- a/src/sfnt/pngshim.c
++++ b/src/sfnt/pngshim.c
+@@ -328,6 +328,13 @@
+ 
+     if ( populate_map_and_metrics )
+     {
++      /* reject too large bitmaps similarly to the rasterizer */
++      if ( imgHeight > 0x7FFF || imgWidth > 0x7FFF )
++      {
++        error = FT_THROW( Array_Too_Large );
++        goto DestroyExit;
++      }
++
+       metrics->width  = (FT_UShort)imgWidth;
+       metrics->height = (FT_UShort)imgHeight;
+ 
+@@ -336,13 +343,6 @@
+       map->pixel_mode = FT_PIXEL_MODE_BGRA;
+       map->pitch      = (int)( map->width * 4 );
+       map->num_grays  = 256;
+-
+-      /* reject too large bitmaps similarly to the rasterizer */
+-      if ( map->rows > 0x7FFF || map->width > 0x7FFF )
+-      {
+-        error = FT_THROW( Array_Too_Large );
+-        goto DestroyExit;
+-      }
+     }
+ 
+     /* convert palette/gray image to rgb */
diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 24757af09e3d..8757702bb8e0 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -45,6 +45,7 @@ in stdenv.mkDerivation rec {
 
   patches =
     [ ./enable-table-validation.patch
+      ./CVE-2020-15999.patch
     ] ++
     optional useEncumberedCode ./enable-subpixel-rendering.patch;
 
