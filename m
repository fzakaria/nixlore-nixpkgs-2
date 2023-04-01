From: "Aroun Olorin" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] inline desktopItem and nixpkgs-fmt
Date: Sat, 01 Apr 2023 05:00:41 +0000
Message-ID: <224169.patch.ecf416f0f7a8@nixpkgs.nixlore.dev>
In-Reply-To: <224169@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169/commits/ecf416f0f7a8cdff9195601acb7dd9dff3030255
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/anylogic/default.nix        | 108 +++++++++---------
 1 file changed, 55 insertions(+), 53 deletions(-)

diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
index ff6f23e2eab5..8b8694643494 100644
--- a/pkgs/applications/science/logic/anylogic/default.nix
+++ b/pkgs/applications/science/logic/anylogic/default.nix
@@ -1,68 +1,70 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gnutar,
-  steam-run,
-  makeDesktopItem,
-  copyDesktopItems,
-}: let
-  desktopItem = makeDesktopItem {
-    desktopName = "AnyLogic Personal Learning Edition";
-    genericName = "AnyLogic Personal Learning Edition - for beginners and students";
-    categories = ["Science"];
-    exec = "anylogic";
-    name = "anylogic-ple";
-    icon = "anylogic-ple";
-  };
-in
-  stdenv.mkDerivation rec {
-    pname = "anylogic-ple";
-    version = "8.8.2";
+{ lib
+, stdenv
+, fetchurl
+, gnutar
+, steam-run
+, makeDesktopItem
+, copyDesktopItems
+,
+}:
+stdenv.mkDerivation rec {
+  pname = "anylogic-ple";
+  version = "8.8.2";
 
-    src = fetchurl {
-      url = "https://files.anylogic.com/${pname}-${version}.linux.x86_64.tgz.bin";
-      sha256 = "0n372fq6q1pr0y3qxwdf5xxx9phmlyrjjgji861qilrqdg4cmzcp";
-    };
+  src = fetchurl {
+    url = "https://files.anylogic.com/${pname}-${version}.linux.x86_64.tgz.bin";
+    sha256 = "0n372fq6q1pr0y3qxwdf5xxx9phmlyrjjgji861qilrqdg4cmzcp";
+  };
 
-    nativeBuildInputs = [ copyDesktopItems ];
-    buildInputs = [ steam-run ];
+  nativeBuildInputs = [ copyDesktopItems ];
+  buildInputs = [ steam-run ];
 
-    dontUnpack = true;
+  dontUnpack = true;
 
-    installPhase = ''
-      runHook preInstall
-      tail -n +374 $src > anylogic_extracted.tgz
-      tar zxf anylogic_extracted.tgz
-      rm anylogic_extracted.tgz
-      cd ./anylogic
-      pwd
-      chmod -R a+wr plugins/com.anylogic.examples_*
-      cd ..
-      mkdir -p $out/opt
-      mv anylogic $out/opt
-      mkdir -p $out/share/icons
-      ln -s $out/opt/anylogic/icon.xpm $out/share/icons/anylogic-ple.xpm
+  installPhase = ''
+    runHook preInstall
+    tail -n +374 $src > anylogic_extracted.tgz
+    tar zxf anylogic_extracted.tgz
+    rm anylogic_extracted.tgz
+    cd ./anylogic
+    pwd
+    chmod -R a+wr plugins/com.anylogic.examples_*
+    cd ..
+    mkdir -p $out/opt
+    mv anylogic $out/opt
+    mkdir -p $out/share/icons
+    ln -s $out/opt/anylogic/icon.xpm $out/share/icons/anylogic-ple.xpm
 
-      mkdir -p $out/bin
-      cat > $out/bin/anylogic <<EOF
-      #! $SHELL -e
-      exec ${steam-run}/bin/steam-run $out/opt/anylogic/anylogic
-      EOF
-      chmod +x $out/bin/anylogic
+    mkdir -p $out/bin
+    cat > $out/bin/anylogic <<EOF
+    #! $SHELL -e
+    exec ${steam-run}/bin/steam-run $out/opt/anylogic/anylogic
+    EOF
+    chmod +x $out/bin/anylogic
 
-      runHook postInstall
-    '';
+    runHook postInstall
+  '';
 
-    desktopItems = [desktopItem];
+  desktopItems = [
+    (makeDesktopItem
+      {
+        desktopName = "AnyLogic Personal Learning Edition";
+        genericName = "AnyLogic Personal Learning Edition - for beginners and students";
+        categories = [ "Science" ];
+        exec = "anylogic";
+        name = "anylogic-ple";
+        icon = "anylogic-ple";
+      })
+  ];
 
-    meta = with lib; {
+  meta = with lib;
+    {
       homepage = "https://www.anylogic.com/";
       description = "AnyLogic Personal Learning Edition - for beginners and students";
       longDescription = "AnyLogic is a cross-platform multimethod simulation modeling tool developed by The AnyLogic Company (former XJ Technologies). It supports agent-based, discrete event, and system dynamics simulation methodologies";
       sourceProvenance = with sourceTypes; [ binaryBytecode ];
       license = licenses.unfreeRedistributable;
-      platforms = ["x86_64-linux" "x86_64-darwin"];
+      platforms = [ "x86_64-linux" "x86_64-darwin" ];
       maintainers = with maintainers; [ zahrun ];
     };
-  }
+}
