From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] burpsuite: use native instead of bundled chromium
Date: Fri, 16 Oct 2020 04:26:50 +0000
Message-ID: <100677.patch.d389059c3bff@nixpkgs.nixlore.dev>
In-Reply-To: <100677@nixpkgs.nixlore.dev>
References: <100677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100677/commits/d389059c3bff8010152e0c55826742bd37fb7796
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/burpsuite/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index ef7e28fd20f6..c0713dc99060 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, jre, runtimeShell }:
+{ stdenv, fetchurl, jre, writeShellScript, chromium, unzip }:
 
 let
   version = "2020.9.2";
@@ -7,8 +7,10 @@ let
     url = "https://portswigger.net/Burp/Releases/Download?productId=100&version=${version}&type=Jar";
     sha256 = "d4a3abd973ae79fb1c21926dd1323d6d74763fa59bbc70d0105eccf7f41811ee";
   };
-  launcher = ''
-    #!${runtimeShell}
+  launcher = writeShellScript "burpsuite-launcher" ''
+    eval "$(${unzip}/bin/unzip -p ${jar} chromium.properties)"
+    mkdir -p "$HOME/.BurpSuite/burpbrowser/$linux64"
+    ln -sf "${chromium}/bin/chromium" "$HOME/.BurpSuite/burpbrowser/$linux64/chrome"
     exec ${jre}/bin/java -jar ${jar} "$@"
   '';
 in stdenv.mkDerivation {
@@ -16,8 +18,7 @@ in stdenv.mkDerivation {
   inherit version;
   buildCommand = ''
     mkdir -p $out/bin
-    echo "${launcher}" > $out/bin/burpsuite
-    chmod +x $out/bin/burpsuite
+    cp "${launcher}" $out/bin/burpsuite
   '';
 
   preferLocalBuild = true;
