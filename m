From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Apply suggestions from code review
Date: Mon, 21 Mar 2022 14:32:55 +0000
Message-ID: <165117.patch.965c88134613@nixpkgs.nixlore.dev>
In-Reply-To: <165117@nixpkgs.nixlore.dev>
References: <165117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165117/commits/965c88134613dd51fdd132aa38fb0d6fb6cd26bd
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mupdf/default.nix | 49 +++++++++++++-----------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index cc50387a28e1..2ec1ed2ee4cb 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -58,9 +58,9 @@ stdenv.mkDerivation rec {
     ++ lib.optionals (!enableX11) [ "HAVE_X11=no" ]
     ++ lib.optionals (!enableGL) [ "HAVE_GLUT=no" ];
 
-  nativeBuildInputs =
-    [ pkg-config ] ++ lib.optional (enableGL || enableX11) copyDesktopItems
-                   ++ lib.optional stdenv.isDarwin desktopToDarwinBundle;
+  nativeBuildInputs = [ pkg-config ]
+    ++ lib.optional (enableGL || enableX11) copyDesktopItems
+    ++ lib.optional stdenv.isDarwin desktopToDarwinBundle;
 
   buildInputs = [ freetype harfbuzz openjpeg jbig2dec libjpeg gumbo ]
     ++ lib.optional stdenv.isDarwin xcbuild
@@ -80,26 +80,29 @@ stdenv.mkDerivation rec {
     rm -rf thirdparty/{curl,freetype,glfw,harfbuzz,jbig2dec,libjpeg,openjpeg,zlib}
   '';
 
-  desktopItems = [ (makeDesktopItem {
-                      name = pname;
-                      desktopName = pname;
-                      comment = meta.description;
-                      icon = "mupdf";
-                      exec = "${pname} %f";
-                      terminal = false;
-                      mimeTypes = [ "application/epub+zip"
-                                    "application/oxps"
-                                    "application/pdf"
-                                    "application/vnd.ms-xpsdocument"
-                                    "application/x-cbz"
-                                    "application/x-pdf"
-                                  ];
-                      categories = [ "Graphics" "Viewer" ];
-                      keywords = [ "mupdf" "comic" "document" "ebook" "viewer"
-                                   "cbz" "epub" "fb2" "pdf" "xps"
-                                 ];
-                    })
-                 ];
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = pname;
+      comment = meta.description;
+      icon = "mupdf";
+      exec = "${pname} %f";
+      terminal = false;
+      mimeTypes = [
+        "application/epub+zip"
+        "application/oxps"
+        "application/pdf"
+        "application/vnd.ms-xpsdocument"
+        "application/x-cbz"
+        "application/x-pdf"
+      ];
+      categories = [ "Graphics" "Viewer" ];
+      keywords = [
+        "mupdf" "comic" "document" "ebook" "viewer"
+        "cbz" "epub" "fb2" "pdf" "xps"
+      ];
+    })
+  ];
 
   postInstall = ''
     mkdir -p "$out/lib/pkgconfig"
