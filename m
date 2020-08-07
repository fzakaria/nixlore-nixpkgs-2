From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] joypixels: Refactor src and installPhase for clarity
Date: Fri, 07 Aug 2020 20:20:14 +0000
Message-ID: <94892.patch.568beeaa28ce@nixpkgs.nixlore.dev>
In-Reply-To: <94892@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892/commits/568beeaa28ce79d399d5ccc7511c019a1731d38c
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/joypixels/default.nix | 65 ++++++++++++++++-----------
 1 file changed, 39 insertions(+), 26 deletions(-)

diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
index 3806da6c9f39..fabffe88d91a 100644
--- a/pkgs/data/fonts/joypixels/default.nix
+++ b/pkgs/data/fonts/joypixels/default.nix
@@ -1,42 +1,55 @@
 { stdenv, fetchurl }:
 
-stdenv.mkDerivation rec {
-  inherit (stdenv.hostPlatform) system;
+let inherit (stdenv.hostPlatform) system;
 
-  throwSystem = throw "Unsupported system: ${system}";
+    throwSystem = throw "Unsupported system: ${system}";
 
-  pname = "joypixels";
-  version = "6.0.0";
+    systemTag = {
+      x86_64-darwin = "nix-darwin";
+      x86_64-linux = "nix-os";
+    }.${system} or throwSystem;
+
+    capitalized = {
+      x86_64-darwin = systemTag;
+      x86_64-linux = "NixOS";
+    }.${system} or throwSystem;
+
+    fontFile = {
+      x86_64-darwin = "Apple%20Color%20Emoji.ttc";
+      x86_64-linux = "joypixels-android.ttf";
+    }.${system} or throwSystem;
 
-  url = {
-    x86_64-darwin = "https://cdn.joypixels.com/distributions/nix-darwin/font/6.0.0/Apple%20Color%20Emoji.ttc";
-    x86_64-linux = "https://cdn.joypixels.com/distributions/nix-os/font/${version}/joypixels-android.ttf";
-  }.${system} or throwSystem;
+    name = {
+      x86_64-darwin = "joypixels-apple-color-emoji.ttc";
+      x86_64-linux = fontFile;
+    }.${system} or throwSystem;
 
-  name = {
-    x86_64-darwin = "joypixels-apple-color-emoji.ttc";
-    x86_64-linux = "joypixels-android.ttf";
-  }.${system} or throwSystem;
+    ext = {
+      x86_64-darwin = "ttc";
+      x86_64-linux = "ttf";
+    }.${system} or throwSystem;
 
-  sha256 = {
-    x86_64-darwin = "043980g0dlp8vd4qkbx6298fwz8ns0iwbxm0f8czd9s7n2xm4npq";
-    x86_64-linux = "1vxqsqs93g4jyp01r47lrpcm0fmib2n1vysx32ksmfxmprimb75s";
-  }.${system} or throwSystem;
+    sha256 = {
+      x86_64-darwin = "043980g0dlp8vd4qkbx6298fwz8ns0iwbxm0f8czd9s7n2xm4npq";
+      x86_64-linux = "1vxqsqs93g4jyp01r47lrpcm0fmib2n1vysx32ksmfxmprimb75s";
+    }.${system} or throwSystem;
+
+in
+
+stdenv.mkDerivation rec {
+  pname = "joypixels";
+  version = "6.0.0";
 
   src = fetchurl {
-    inherit url name sha256;
+    inherit name sha256;
+    url = "https://cdn.joypixels.com/distributions/${systemTag}/font/${version}/${fontFile}";
   };
 
   dontUnpack = true;
 
-  installPhase = {
-    x86_64-darwin = ''
-      install -Dm644 $src $out/share/fonts/truetype/joypixels.ttc
-    '';
-    x86_64-linux = ''
-      install -Dm644 $src $out/share/fonts/truetype/joypixels.ttf
-    '';
-  }.${system} or throwSystem;
+  installPhase = ''
+    install -Dm644 $src $out/share/fonts/truetype/joypixels.${ext}
+  '';
 
   meta = with stdenv.lib; {
     description = "Emoji as a Service (formerly EmojiOne)";
