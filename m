From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] joypixels: Add support for darwin
Date: Fri, 07 Aug 2020 20:20:13 +0000
Message-ID: <94892.patch.e0ad840a0602@nixpkgs.nixlore.dev>
In-Reply-To: <94892@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892/commits/e0ad840a06029a49ee8d3b8b1f871efa78c9e905
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/joypixels/default.nix | 37 +++++++++++++++++++++++----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
index efc2d70d1c8c..3806da6c9f39 100644
--- a/pkgs/data/fonts/joypixels/default.nix
+++ b/pkgs/data/fonts/joypixels/default.nix
@@ -1,24 +1,51 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
+  inherit (stdenv.hostPlatform) system;
+
+  throwSystem = throw "Unsupported system: ${system}";
+
   pname = "joypixels";
   version = "6.0.0";
 
+  url = {
+    x86_64-darwin = "https://cdn.joypixels.com/distributions/nix-darwin/font/6.0.0/Apple%20Color%20Emoji.ttc";
+    x86_64-linux = "https://cdn.joypixels.com/distributions/nix-os/font/${version}/joypixels-android.ttf";
+  }.${system} or throwSystem;
+
+  name = {
+    x86_64-darwin = "joypixels-apple-color-emoji.ttc";
+    x86_64-linux = "joypixels-android.ttf";
+  }.${system} or throwSystem;
+
+  sha256 = {
+    x86_64-darwin = "043980g0dlp8vd4qkbx6298fwz8ns0iwbxm0f8czd9s7n2xm4npq";
+    x86_64-linux = "1vxqsqs93g4jyp01r47lrpcm0fmib2n1vysx32ksmfxmprimb75s";
+  }.${system} or throwSystem;
+
   src = fetchurl {
-    url = "https://cdn.joypixels.com/distributions/nix-os/font/${version}/joypixels-android.ttf";
-    sha256 = "1vxqsqs93g4jyp01r47lrpcm0fmib2n1vysx32ksmfxmprimb75s";
+    inherit url name sha256;
   };
 
   dontUnpack = true;
 
-  installPhase = ''
-    install -Dm644 $src $out/share/fonts/truetype/joypixels.ttf
-  '';
+  installPhase = {
+    x86_64-darwin = ''
+      install -Dm644 $src $out/share/fonts/truetype/joypixels.ttc
+    '';
+    x86_64-linux = ''
+      install -Dm644 $src $out/share/fonts/truetype/joypixels.ttf
+    '';
+  }.${system} or throwSystem;
 
   meta = with stdenv.lib; {
     description = "Emoji as a Service (formerly EmojiOne)";
     homepage = "https://www.joypixels.com/";
     license = licenses.unfree;
     maintainers = with maintainers; [ toonn jtojnar ];
+    platforms = [
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
   };
 }
