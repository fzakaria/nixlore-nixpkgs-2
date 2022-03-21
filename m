From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mupdf: Refactor to use makeDesktopItem and copyDesktopItems
Date: Mon, 21 Mar 2022 14:32:51 +0000
Message-ID: <165117.patch.5acd1788394b@nixpkgs.nixlore.dev>
In-Reply-To: <165117@nixpkgs.nixlore.dev>
References: <165117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165117/commits/5acd1788394bafe57bdc6611186e9a2e1280ed07
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mupdf/default.nix | 33 +++++++++++++++---------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index 4877051fd982..de4ced3d75f6 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -2,6 +2,8 @@
 , lib
 , fetchurl
 , fetchpatch
+, copyDesktopItems
+, makeDesktopItem
 , desktopToDarwinBundle
 , pkg-config
 , freetype
@@ -57,7 +59,8 @@ stdenv.mkDerivation rec {
     ++ lib.optionals (!enableGL) [ "HAVE_GLUT=no" ];
 
   nativeBuildInputs =
-    [ pkg-config ] ++ lib.optional stdenv.isDarwin desktopToDarwinBundle;
+    [ pkg-config ] ++ lib.optional (enableGL || enableX11) copyDesktopItems
+                   ++ lib.optional stdenv.isDarwin desktopToDarwinBundle;
 
   buildInputs = [ freetype harfbuzz openjpeg jbig2dec libjpeg gumbo ]
     ++ lib.optional stdenv.isDarwin xcbuild
@@ -77,6 +80,23 @@ stdenv.mkDerivation rec {
     rm -rf thirdparty/{curl,freetype,glfw,harfbuzz,jbig2dec,libjpeg,openjpeg,zlib}
   '';
 
+  desktopItems = [ (makeDesktopItem {
+                      name = pname;
+                      desktopName = pname;
+                      comment = meta.description;
+                      icon = "mupdf-icon";
+                      exec = "${pname} %f";
+                      terminal = false;
+                      mimeTypes = [ "application/epub+zip"
+                                    "application/oxps"
+                                    "application/pdf"
+                                    "application/vnd.ms-xpsdocument"
+                                    "application/x-cbz"
+                                    "application/x-pdf"
+                                  ];
+                    })
+                 ];
+
   postInstall = ''
     mkdir -p "$out/lib/pkgconfig"
     cat >"$out/lib/pkgconfig/mupdf.pc" <<EOF
@@ -94,17 +114,6 @@ stdenv.mkDerivation rec {
     moveToOutput "bin" "$bin"
   '' + lib.optionalString enableX11 ''
     ln -s "$bin/bin/mupdf-x11" "$bin/bin/mupdf"
-    mkdir -p $bin/share/applications
-    cat > $bin/share/applications/mupdf.desktop <<EOF
-    [Desktop Entry]
-    Type=Application
-    Version=1.0
-    Name=mupdf
-    Comment=PDF viewer
-    Exec=$bin/bin/mupdf-x11 %f
-    Terminal=false
-    MimeType=application/pdf;application/x-pdf;application/x-cbz;application/oxps;application/vnd.ms-xpsdocument;application/epub+zip
-    EOF
   '';
 
   enableParallelBuilding = true;
