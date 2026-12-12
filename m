From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] asc: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:21 +0000
Message-ID: <601557.patch.9d4aa2384ddd@nixpkgs.nixlore.dev>
In-Reply-To: <601557@nixpkgs.nixlore.dev>
References: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557/commits/9d4aa2384dddf885615bafc8bc2c6887f224a704
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asc/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asc/package.nix b/pkgs/by-name/as/asc/package.nix
index 12e9763b844c..96428fccd761 100644
--- a/pkgs/by-name/as/asc/package.nix
+++ b/pkgs/by-name/as/asc/package.nix
@@ -42,7 +42,14 @@ stdenv.mkDerivation {
     hash = "sha256-atamYCN2mOqxV6auToTeWdpKuFfC+GLfLdRsfT0ouwQ=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    perl
+    pkg-config
+    zip
+  ];
 
   buildInputs = [
     SDL
@@ -56,9 +63,7 @@ stdenv.mkDerivation {
     libjpeg
     wxwidgets_3_2
     lua
-    perl
     zlib
-    zip
     bzip2
     libpng
     libtiff
@@ -70,6 +75,12 @@ stdenv.mkDerivation {
     libsigcxx_2_0
   ];
 
+  configureFlags = [
+    "--with-wx-config=${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}"
+    "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}"
+    "ac_cv_path_freetype_config=${lib.getExe' (lib.getDev freetype) "freetype-config"}"
+  ];
+
   meta = {
     description = "Turn based strategy game";
 
