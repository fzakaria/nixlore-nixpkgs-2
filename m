From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lato: use mkDerivation
Date: Sat, 01 Oct 2022 16:55:05 +0000
Message-ID: <193941.patch.3ed9b4725dd6@nixpkgs.nixlore.dev>
In-Reply-To: <193941@nixpkgs.nixlore.dev>
References: <193941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193941/commits/3ed9b4725dd642547cb7ab8b73e2594b6be76932
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/lato/default.nix | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/data/fonts/lato/default.nix b/pkgs/data/fonts/lato/default.nix
index 76effcf97cd0..4638aea66565 100644
--- a/pkgs/data/fonts/lato/default.nix
+++ b/pkgs/data/fonts/lato/default.nix
@@ -1,16 +1,26 @@
-{ lib, fetchzip }:
+{ lib, stdenv, fetchzip }:
 
-fetchzip {
-  name = "lato-2.0";
+stdenv.mkDerivation {
+  pname = "lato";
+  version = "2.0";
 
-  url = "https://www.latofonts.com/download/Lato2OFL.zip";
+  src = fetchzip {
+    url = "https://www.latofonts.com/download/Lato2OFL.zip";
+    hash = "sha256-n1TsqigCQIGqyGLGTjLtjHuBf/iCwRlnqh21IHfAuXI=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
 
-  postFetch = ''
-    mkdir -p $out/share/fonts
-    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/lato
+  installPhase = ''
+    runHook preInstall
+    install -D -m 644 -t "$out/share/fonts/truetype" Lato2OFL/*.ttf
+    runHook postInstall
   '';
 
-  sha256 = "1amwn6vcaggxrd2s4zw21s2pr47zmzdf2xfy4x9lxa2cd9bkhvg5";
+  outputHashMode = "recursive";
+  outputHash = "sha256-B9kFLOVn/q2bXBCcha4cd51TgB4NvYxIb4EtkMlfAPg=";
 
   meta = with lib; {
     homepage = "https://www.latofonts.com/";
