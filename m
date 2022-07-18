From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hopper: add darwin support
Date: Mon, 18 Jul 2022 11:38:16 +0000
Message-ID: <181941.patch.272d0d64aeb1@nixpkgs.nixlore.dev>
In-Reply-To: <181941@nixpkgs.nixlore.dev>
References: <181941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181941/commits/272d0d64aeb15e701bb8c8a94aac1021dcba27e9
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/hopper/default.nix         | 134 +++++++++++-------
 1 file changed, 85 insertions(+), 49 deletions(-)

diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index c4214b12f530..267630e566c8 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -8,60 +8,94 @@
 , libbsd
 , libffi_3_3
 , ncurses6
+, undmg
 }:
-
-stdenv.mkDerivation rec {
-  pname = "hopper";
+let
   version = "5.7.0";
   rev = "v4";
 
-  src = fetchurl {
-    url = "https://d2ap6ypl1xbe4k.cloudfront.net/Hopper-${rev}-${version}-Linux-demo.pkg.tar.xz";
-    hash = "sha256-yvNNt10GRbNCr4ycG3U5kkqe+lVtiTh78iqAdY7Y5WQ=";
+  linux = {
+    src = fetchurl {
+      url = "https://d2ap6ypl1xbe4k.cloudfront.net/Hopper-${rev}-${version}-Linux-demo.pkg.tar.xz";
+      hash = "sha256-yvNNt10GRbNCr4ycG3U5kkqe+lVtiTh78iqAdY7Y5WQ=";
+    };
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      wrapQtAppsHook
+    ];
+
+    buildInputs = [
+      gnustep.libobjc
+      libbsd
+      libffi_3_3
+      ncurses6
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      mkdir -p $out/lib
+      mkdir -p $out/share
+
+      cp $sourceRoot/opt/hopper-${rev}/bin/Hopper $out/bin/hopper
+      cp \
+        --archive \
+        $sourceRoot/opt/hopper-${rev}/lib/libBlocksRuntime.so* \
+        $sourceRoot/opt/hopper-${rev}/lib/libdispatch.so* \
+        $sourceRoot/opt/hopper-${rev}/lib/libgnustep-base.so* \
+        $sourceRoot/opt/hopper-${rev}/lib/libHopperCore.so* \
+        $sourceRoot/opt/hopper-${rev}/lib/libkqueue.so* \
+        $sourceRoot/opt/hopper-${rev}/lib/libobjcxx.so* \
+        $sourceRoot/opt/hopper-${rev}/lib/libpthread_workqueue.so* \
+        $out/lib
+
+      cp -r $sourceRoot/usr/share $out
+
+      runHook postInstall
+    '';
+
+    postFixup = ''
+      substituteInPlace "$out/share/applications/hopper-${rev}.desktop" \
+        --replace "Exec=/opt/hopper-${rev}/bin/Hopper" "Exec=$out/bin/hopper"
+    '';
   };
 
-  sourceRoot = ".";
+  darwin = {
+    src = fetchurl {
+      url = "https://d2ap6ypl1xbe4k.cloudfront.net/Hopper-${version}-demo.dmg";
+      hash = "sha256-MhquCcgei+wpocKhVOF0uAkPT0U58w9SE5yhYX7Cad0=";
+    };
+    appName = "Hopper Disassembler ${rev}.app";
+
+    nativeBuildInputs = [ undmg ];
+
+    installPhase = ''
+      runHook preInstall
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    gnustep.libobjc
-    libbsd
-    libffi_3_3
-    ncurses6
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    mkdir -p $out/lib
-    mkdir -p $out/share
-
-    cp $sourceRoot/opt/hopper-${rev}/bin/Hopper $out/bin/hopper
-    cp \
-      --archive \
-      $sourceRoot/opt/hopper-${rev}/lib/libBlocksRuntime.so* \
-      $sourceRoot/opt/hopper-${rev}/lib/libdispatch.so* \
-      $sourceRoot/opt/hopper-${rev}/lib/libgnustep-base.so* \
-      $sourceRoot/opt/hopper-${rev}/lib/libHopperCore.so* \
-      $sourceRoot/opt/hopper-${rev}/lib/libkqueue.so* \
-      $sourceRoot/opt/hopper-${rev}/lib/libobjcxx.so* \
-      $sourceRoot/opt/hopper-${rev}/lib/libpthread_workqueue.so* \
-      $out/lib
-
-    cp -r $sourceRoot/usr/share $out
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    substituteInPlace "$out/share/applications/hopper-${rev}.desktop" \
-      --replace "Exec=/opt/hopper-${rev}/bin/Hopper" "Exec=$out/bin/hopper"
-  '';
+      APP_DIR="$out/Applications/$appName"
+      mkdir -p "$APP_DIR"
+      cp -Tr "$appName" "$APP_DIR"
+
+      mkdir -p "$out/bin"
+      cat << EOF > "$out/bin/hopper"
+      #!${stdenv.shell}
+      exec "$APP_DIR/Contents/MacOS/hopper" "$@"
+      EOF
+      chmod +x "$out/bin/hopper"
+
+      runHook postInstall
+    '';
+  };
+
+  args = if stdenv.targetPlatform.isDarwin then darwin else linux;
+
+in stdenv.mkDerivation ({
+  pname = "hopper";
+  inherit version rev;
+
+  sourceRoot = ".";
 
   meta = with lib; {
     homepage = "https://www.hopperapp.com/index.html";
@@ -74,6 +108,8 @@ stdenv.mkDerivation rec {
       luis
       Enteee
     ];
-    platforms = [ "x86_64-linux" /* aarch64-linux is not supported */ ];
+    platforms =
+      [ "x86_64-linux" /* aarch64-linux is not supported */ ] ++
+      platforms.darwin;
   };
-}
+} // args)
