From: "Vilsol" <me@vil.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] eparakstitajs3: init at 1.7.1
Date: Fri, 01 Sep 2023 07:40:05 +0000
Message-ID: <252719.patch.c8ee75e9fa24@nixpkgs.nixlore.dev>
In-Reply-To: <252719@nixpkgs.nixlore.dev>
References: <252719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252719/commits/c8ee75e9fa248e3ed18fc03647052a879e0a2c22
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/eparakstitajs3/default.nix           | 129 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 131 insertions(+)
 create mode 100644 pkgs/applications/misc/eparakstitajs3/default.nix

diff --git a/pkgs/applications/misc/eparakstitajs3/default.nix b/pkgs/applications/misc/eparakstitajs3/default.nix
new file mode 100644
index 0000000000000..0b56172eb8ad6
--- /dev/null
+++ b/pkgs/applications/misc/eparakstitajs3/default.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  pkgs,
+  stdenv,
+  fetchurl,
+  buildFHSEnv,
+  bash,
+  writeText,
+  makeDesktopItem,
+  copyDesktopItems,
+  writeScriptBin,
+  runtimeShell,
+  autoPatchelfHook
+}:
+
+let
+  eparakstitajs = (
+    stdenv.mkDerivation rec {
+      pname = "eparakstitajs3";
+      version = "1.7.1";
+
+      src = fetchurl {
+        url = "https://www.eparaksts.lv/files/ep3updates/eparakstitajs3-${version}_amd64.tar.gz";
+        sha256 = "sha256-OdoJqZvw3umqEpvzbKN2qmF4Mq0XSC7AIu8DlJ061L4=";
+      };
+
+      nativeBuildInputs = [
+        copyDesktopItems
+      ];
+
+      desktopItems = [
+        (makeDesktopItem {
+          name = "eparakstitajs3";
+          desktopName = "eParakstītājs 3.0";
+          exec = "eparakstitajs3";
+          icon = "eparakstitajs3";
+          comment = "LVRTC signed document authoring tool";
+          categories = [
+            "Application"
+            "Viewer"
+          ];
+          mimeTypes = [
+            "application/pdf"
+            "application/lv.eme.edoc"
+            "application/vnd.etsi.asic-e+zip"
+          ];
+        })
+      ];
+
+      fakeDPKG = writeScriptBin "dpkg" ''
+        #!${runtimeShell}
+
+        # A dpkg shim
+        # This app has hardcoded calls for version checks
+
+        usage() {
+            echo 'dpkg -s <pkg-name>'
+            exit 1
+        }
+
+        if [ -z "$1" ] || [ "$1" != "-s" ] || [ -z "$2" ]; then usage; fi
+
+        if [ "$2" = "latvia-eid-middleware" ]; then
+          echo "Package: latvia-eid-middleware"
+          echo "Version: ${pkgs.latvia-eid-middleware.version}"
+          echo "Status: install ok installed"
+          exit 0
+        fi
+
+        exit 1
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp -r ./ $out
+
+        mkdir -p $out/lib/app/lib/native/linux64
+        cp -r ./lib/native/linux64/* $out/lib/app/lib/native/linux64/
+
+        mkdir -p $out/bin/special
+        ln -s ${fakeDPKG}/bin/dpkg $out/bin/special/dpkg
+
+        runHook postInstall
+      '';
+    }
+  );
+in
+buildFHSEnv rec {
+  name = "eparakstitajs3";
+
+  targetPkgs = pkgs: with pkgs; [
+    alsa-lib
+    glib
+    gtk2
+    gtk2-x11
+    gtk3
+    gtk3-x11
+    latvia-eid-middleware
+    opensc
+    pango
+    pcscliteWithPolkit
+    xdg-utils
+    xorg.libX11
+    xorg.libXext
+    xorg.libXi
+    xorg.libXrender
+    xorg.libXtst
+    zlib
+  ];
+
+  runScript = "${bash}/bin/bash ${
+    writeText "eparakstitajs3-wrapper"
+    ''
+    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${eparakstitajs}/lib/native/linux64
+    export PATH=$PATH:${eparakstitajs}/bin/special
+    ${eparakstitajs}/bin/eparakstitajs3
+    ''
+  }";
+
+  meta = with lib; {
+    description = "Application software to sign and validate documents in EDOC and PDF formats.";
+    homepage = "https://www.eparaksts.lv/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ vilsol ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3bc66b16e033..b14f66b738c33 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31539,6 +31539,8 @@ with pkgs;
 
   eos-installer = callPackage ../applications/misc/eos-installer { };
 
+  eparakstitajs3 = callPackage ../applications/misc/eparakstitajs3 { };
+
   latvia-eid-middleware = callPackage ../tools/misc/latvia-eid-middleware { };
 
   epdfview = callPackage ../applications/misc/epdfview { };
