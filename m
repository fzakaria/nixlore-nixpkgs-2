From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mupdf: Add icon
Date: Mon, 21 Mar 2022 14:32:53 +0000
Message-ID: <165117.patch.cae1f166b38f@nixpkgs.nixlore.dev>
In-Reply-To: <165117@nixpkgs.nixlore.dev>
References: <165117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165117/commits/cae1f166b38fcbc1ae9da8ae7b467fa5ec402e59
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mupdf/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index 9f58ef6a381c..50a63b9869a1 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
                       name = pname;
                       desktopName = pname;
                       comment = meta.description;
-                      icon = "mupdf-icon";
+                      icon = "mupdf";
                       exec = "${pname} %f";
                       terminal = false;
                       mimeTypes = [ "application/epub+zip"
@@ -118,6 +118,8 @@ stdenv.mkDerivation rec {
     moveToOutput "bin" "$bin"
   '' + lib.optionalString enableX11 ''
     ln -s "$bin/bin/mupdf-x11" "$bin/bin/mupdf"
+    mkdir -p $bin/share/icons/hicolor/48x48/apps
+    cp docs/logo/mupdf.png $bin/share/icons/hicolor/48x48/apps
   '';
 
   enableParallelBuilding = true;
