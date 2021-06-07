From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lispPackages.nyxt-unwrapped: rename from lispPackages.nyxt
Date: Mon, 07 Jun 2021 15:07:45 +0000
Message-ID: <126082.patch.c6598c61e741@nixpkgs.nixlore.dev>
In-Reply-To: <126082@nixpkgs.nixlore.dev>
References: <126082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126082/commits/c6598c61e74135b3b3848da46af62f0ee59ce9aa
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/nyxt/default.nix             | 12 ++++++------
 pkgs/development/lisp-modules/lisp-packages.nix      | 11 +++++++----
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
index 5af706a73d56..6b00e5479472 100644
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ b/pkgs/applications/networking/browsers/nyxt/default.nix
@@ -18,9 +18,9 @@
 
 stdenv.mkDerivation rec {
   pname = "nyxt";
-  inherit (lispPackages.nyxt.meta) version;
+  inherit (lispPackages.nyxt-unwrapped.meta) version;
 
-  src = lispPackages.nyxt;
+  src = lispPackages.nyxt-unwrapped;
 
   nativeBuildInputs = [ wrapGAppsHook ];
   buildInputs = [
@@ -58,8 +58,8 @@ stdenv.mkDerivation rec {
     '' + (if stdenv.isDarwin then ''
       mkdir -p $out/bin $out/Applications/Nyxt.app/Contents
       pushd $out/Applications/Nyxt.app/Contents
-      install -Dm644 $src/lib/common-lisp/nyxt/assets/Info.plist Info.plist
-      install -Dm644 $src/lib/common-lisp/nyxt/assets/nyxt.icns Resources/nyxt.icns
+      install -Dm644 $src/lib/common-lisp/nyxt-unwrapped/assets/Info.plist Info.plist
+      install -Dm644 $src/lib/common-lisp/nyxt-unwrapped/assets/nyxt.icns Resources/nyxt.icns
       install -Dm755 $src/bin/nyxt MacOS/nyxt
       popd
 
@@ -71,10 +71,10 @@ stdenv.mkDerivation rec {
       ln -s $out/Applications/Nyxt.app/Contents/MacOS/nyxt $out/bin/nyxt
     '' else ''
       mkdir -p $out/share/applications/
-      sed "s/VERSION/$version/" $src/lib/common-lisp/nyxt/assets/nyxt.desktop > $out/share/applications/nyxt.desktop
+      sed "s/VERSION/$version/" $src/lib/common-lisp/nyxt-unwrapped/assets/nyxt.desktop > $out/share/applications/nyxt.desktop
       for i in 16 32 128 256 512; do
         mkdir -p "$out/share/icons/hicolor/''${i}x''${i}/apps/"
-        cp -f $src/lib/common-lisp/nyxt/assets/nyxt_''${i}x''${i}.png "$out/share/icons/hicolor/''${i}x''${i}/apps/nyxt.png"
+        cp -f $src/lib/common-lisp/nyxt-unwrapped/assets/nyxt_''${i}x''${i}.png "$out/share/icons/hicolor/''${i}x''${i}/apps/nyxt.png"
       done
 
       install -Dm755 $src/bin/nyxt $out/bin/nyxt
diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
index 74ae5a05b575..10eb880fe663 100644
--- a/pkgs/development/lisp-modules/lisp-packages.nix
+++ b/pkgs/development/lisp-modules/lisp-packages.nix
@@ -122,8 +122,8 @@ let lispPackages = rec {
 
     asdFilesToKeep = [ "cluffer.asd" "cluffer-base.asd" "cluffer-simple-buffer.asd" "cluffer-simple-line.asd" "cluffer-standard-buffer.asd" "cluffer-standard-line.asd" ];
   };
-  nyxt = pkgs.lispPackages.buildLispPackage rec {
-    baseName = "nyxt";
+  nyxt-unwrapped = pkgs.lispPackages.buildLispPackage rec {
+    baseName = "nyxt-unwrapped";
     version = "2.0.0";
 
     description = "Browser";
@@ -162,9 +162,9 @@ let lispPackages = rec {
             "(asdf/system:component-entry-point (asdf:find-system :nyxt/gi-gtk-application))" \
             "" \
             "(format *error-output* \"Alien objects:~%~s~%\" sb-alien::*shared-objects*)"
-        ' "$out/bin/nyxt-lisp-launcher.sh"
+        ' "$out/bin/${baseName}-lisp-launcher.sh"
 
-        mv "$out/lib/common-lisp/nyxt/nyxt" "$out/bin/"
+        mv "$out/lib/common-lisp/${baseName}/nyxt" "$out/bin/"
       '';
     };
 
@@ -225,5 +225,8 @@ let lispPackages = rec {
       pkgs.sbcl
     ];
   };
+
+  # added 2021-06-14
+  nyxt = throw "lispPackages.nyxt was renamed to lispPackages.nyxt-unwrapped";
 };
 in lispPackages
