From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/42] freetype: add patch for CVE-2023-2004
Date: Sat, 20 May 2023 16:31:51 +0000
Message-ID: <233045.patch.a2db38337ae3@nixpkgs.nixlore.dev>
In-Reply-To: <233045@nixpkgs.nixlore.dev>
References: <233045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233045/commits/a2db38337ae37758015f05c31c6f6166994ed736
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../freetype/2.12.1-CVE-2023-2004.patch       | 24 +++++++++++++++++++
 .../libraries/freetype/default.nix            |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/freetype/2.12.1-CVE-2023-2004.patch

diff --git a/pkgs/development/libraries/freetype/2.12.1-CVE-2023-2004.patch b/pkgs/development/libraries/freetype/2.12.1-CVE-2023-2004.patch
new file mode 100644
index 000000000000..1c7babd5ba05
--- /dev/null
+++ b/pkgs/development/libraries/freetype/2.12.1-CVE-2023-2004.patch
@@ -0,0 +1,24 @@
+Based on upstream e6fda039ad638866b7a6a5d046f03278ba1b7611, adapted
+to apply to 2.12.1.
+
+diff --git a/src/truetype/ttgxvar.c b/src/truetype/ttgxvar.c
+index 6a0edef29..eff7219b8 100644
+--- a/src/truetype/ttgxvar.c
++++ b/src/truetype/ttgxvar.c
+@@ -42,6 +42,7 @@
+ #include <ft2build.h>
+ #include <freetype/internal/ftdebug.h>
+ #include FT_CONFIG_CONFIG_H
++#include <freetype/internal/ftcalc.h>
+ #include <freetype/internal/ftstream.h>
+ #include <freetype/internal/sfnt.h>
+ #include <freetype/tttags.h>
+@@ -1140,7 +1141,7 @@
+                 delta == 1 ? "" : "s",
+                 vertical ? "VVAR" : "HVAR" ));
+ 
+-    *avalue += delta;
++    *avalue = ADD_INT( *avalue, delta );
+ 
+   Exit:
+     return error;
diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 9d94fe0c44ec..f7c83a101a3d 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./enable-table-validation.patch
+    ./2.12.1-CVE-2023-2004.patch
   ] ++ lib.optional useEncumberedCode ./enable-subpixel-rendering.patch;
 
   outputs = [ "out" "dev" ];
