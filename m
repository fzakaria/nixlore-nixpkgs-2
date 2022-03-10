From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] funkin: execute nixfmt
Date: Thu, 10 Mar 2022 17:34:30 +0000
Message-ID: <163583.patch.3146487a4222@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/3146487a4222ee14c358bfc5374e7fdb862688a4
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/funkin/package.nix | 59 ++++++++++++++++--------------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/fu/funkin/package.nix b/pkgs/by-name/fu/funkin/package.nix
index 26f64eaeb071..1ebfa972212a 100644
--- a/pkgs/by-name/fu/funkin/package.nix
+++ b/pkgs/by-name/fu/funkin/package.nix
@@ -18,7 +18,7 @@
   libXinerama,
   libXrandr,
   makeDesktopItem,
-  overrideHaxeLibFromHMM
+  overrideHaxeLibFromHMM,
 }:
 
 stdenv.mkDerivation rec {
@@ -76,33 +76,36 @@ stdenv.mkDerivation rec {
     ++ (overrideHaxeLibFromHMM {
       hmm = lib.importJSON ./hmm.json;
       hashes = lib.importJSON ./hashes.json;
-      packages = (with haxePackages; [
-        # Here, in the same order as in the Project.xml file
-        hxcpp
-
-        lime
-        openfl
-        flixel
-
-        flixel-addons
-        hscript
-        flixel-ui
-        haxeui-core
-        haxeui-flixel
-        flixel-text-input
-        polymod
-        flxanimate
-        hxcodec
-        funkin.vis
-        grig.audio
-
-        format
-        hxp
-        FlxPartialSound
-        thx_core
-        thx_semver
-        json2object
-      ]);
+      packages = (
+        with haxePackages;
+        [
+          # Here, in the same order as in the Project.xml file
+          hxcpp
+
+          lime
+          openfl
+          flixel
+
+          flixel-addons
+          hscript
+          flixel-ui
+          haxeui-core
+          haxeui-flixel
+          flixel-text-input
+          polymod
+          flxanimate
+          hxcodec
+          funkin.vis
+          grig.audio
+
+          format
+          hxp
+          FlxPartialSound
+          thx_core
+          thx_semver
+          json2object
+        ]
+      );
     });
 
   buildInputs = [
