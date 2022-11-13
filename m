From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgovirt: 0.3.8 -> 0.3.9
Date: Sun, 13 Nov 2022 23:32:29 +0000
Message-ID: <201098.patch.e3f1ba45e276@nixpkgs.nixlore.dev>
In-Reply-To: <201098@nixpkgs.nixlore.dev>
References: <201098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201098/commits/e3f1ba45e27629e91defb2bcbdcc83f7ca2003e7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/libgovirt/default.nix      | 19 ++++++++++---------
 .../libgovirt/no-version-script-ld-flag.patch | 14 --------------
 2 files changed, 10 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/libgovirt/no-version-script-ld-flag.patch

diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
index 0815781c21f7..b23e4a62feca 100644
--- a/pkgs/applications/virtualization/libgovirt/default.nix
+++ b/pkgs/applications/virtualization/libgovirt/default.nix
@@ -3,29 +3,28 @@
 , fetchurl
 , glib
 , gnome
-, librest
+, librest_1_0
 , libsoup
+, meson
+, ninja
 , pkg-config
 , gobject-introspection
 }:
 
 stdenv.mkDerivation rec {
   pname = "libgovirt";
-  version = "0.3.8";
+  version = "0.3.9";
 
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/libgovirt/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "HckYYikXa9+p8l/Y+oLAoFi2pgwcyAfHUH7IqTwPHfg=";
+    sha256 = "sha256-sS/DV58tAH5D/vHcwPSz+MEHDC+2o/WLI8U8dmJDIXw=";
   };
 
-  patches = lib.optionals stdenv.isDarwin [
-    # The flag breaks the build on darwin and doesn't seem necessary
-    ./no-version-script-ld-flag.patch
-  ];
-
   nativeBuildInputs = [
+    meson
+    ninja
     pkg-config
     gobject-introspection
   ];
@@ -36,9 +35,11 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     glib
-    librest
+    librest_1_0
   ];
 
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-error";
+
   enableParallelBuilding = true;
 
   passthru = {
diff --git a/pkgs/applications/virtualization/libgovirt/no-version-script-ld-flag.patch b/pkgs/applications/virtualization/libgovirt/no-version-script-ld-flag.patch
deleted file mode 100644
index a837c3bf0642..000000000000
--- a/pkgs/applications/virtualization/libgovirt/no-version-script-ld-flag.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/govirt/Makefile.in
-+++ b/govirt/Makefile.in
-@@ -511,8 +511,7 @@
- libgovirt_la_LDFLAGS = \
- 	-version-info $(LT_CURRENT):$(LT_REVISION):$(LT_AGE)	\
- 	-export-dynamic						\
--	-no-undefined						\
--	-Wl,--version-script=$(srcdir)/govirt.sym
-+	-no-undefined
- 
- libgovirt_la_CFLAGS = \
- 	$(WARNINGFLAGS_C)
-
-Diff finished.  Fri Oct 28 10:36:38 2022
