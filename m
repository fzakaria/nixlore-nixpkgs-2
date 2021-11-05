From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] synology-drive-client: udpate formats;simplify the derivation with qt5.mkDevrivation
Date: Fri, 05 Nov 2021 06:25:15 +0000
Message-ID: <144706.patch.5a34c177d615@nixpkgs.nixlore.dev>
In-Reply-To: <144706@nixpkgs.nixlore.dev>
References: <144706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144706/commits/5a34c177d6154dd2795122c323b4355874a23d99
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../synology-drive-client/default.nix         | 68 ++++++++++++++
 .../networking/synology/drive.nix             | 91 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 69 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/applications/networking/synology-drive-client/default.nix
 delete mode 100644 pkgs/applications/networking/synology/drive.nix

diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
new file mode 100644
index 000000000000..7db15ba37b88
--- /dev/null
+++ b/pkgs/applications/networking/synology-drive-client/default.nix
@@ -0,0 +1,68 @@
+{ stdenv, lib, qt5, fetchurl, autoPatchelfHook, dpkg, glibc, cpio, xar, undmg, gtk3, pango }:
+let
+  pname = "synology-drive-client";
+  buildNumber = "12682";
+  version = "3.0.2";
+  baseUrl = "https://global.download.synology.com/download/Utility/SynologyDriveClient";    
+  meta = with lib; {
+    description = "Desktop application to synchronize files and folders between the computer and the Synology Drive server.";
+    homepage = "https://www.synology.com/en-global/dsm/feature/drive";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ jcouyang ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+  };
+
+  linux = qt5.mkDerivation {
+    inherit pname version;
+
+    src = fetchurl {
+      url = "${baseUrl}/${version}-${buildNumber}/Ubuntu/Installer/x86_64/synology-drive-client-${buildNumber}.x86_64.deb";
+      sha256 = "19fd2r39lb7bb6vkxfxyq0gp3l7pk5wy9fl0r7qwhym2jpi8yv6l";
+    };
+
+    nativeBuildInputs = [ autoPatchelfHook dpkg ];
+
+    buildInputs = [ glibc gtk3 pango ];
+
+    unpackPhase = ''
+      mkdir -p $out
+      dpkg -x $src $out
+      rm -rf $out/usr/lib/nautilus
+      rm -rf $out/opt/Synology/SynologyDrive/package/cloudstation/icon-overlay
+    '';
+
+    installPhase = ''
+      cp -av $out/usr/* $out
+      rm -rf $out/usr
+      runHook postInstall
+    '';
+
+    postInstall = ''
+      substituteInPlace $out/bin/synology-drive --replace /opt $out/opt
+    '';
+  };
+
+  darwin = stdenv.mkDerivation {
+    inherit pname version;
+    
+    src = fetchurl {
+      url = "${baseUrl}/${version}-${buildNumber}/Mac/Installer/synology-drive-client-${buildNumber}.dmg";
+      sha256 = "1mlv8gxzivgxm59mw1pd63yq9d7as79ihm7166qyy0h0b0m04q2m";
+    };
+
+    nativeBuildInputs = [ cpio xar undmg ];
+
+    postUnpack = ''
+      xar -xf 'Install Synology Drive Client.pkg'
+      cd synology-drive.installer.pkg
+      gunzip -dc Payload | cpio -i
+    '';
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      mkdir -p $out/Applications/
+      cp -R 'Synology Drive Client.app' $out/Applications/
+    '';
+  };
+in if stdenv.isDarwin then darwin else linux
diff --git a/pkgs/applications/networking/synology/drive.nix b/pkgs/applications/networking/synology/drive.nix
deleted file mode 100644
index 06dbe00b81a6..000000000000
--- a/pkgs/applications/networking/synology/drive.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{ pkgs }:
-with pkgs;
-let
-  pname = "synology-drive-client";
-  buildNumber = "12682";
-  version = "3.0.2";
-  baseUrl =
-    "https://global.download.synology.com/download/Utility/SynologyDriveClient";
-  dmgImage =
-    "${baseUrl}/${version}-${buildNumber}/Mac/Installer/synology-drive-client-${buildNumber}.dmg";
-  debImage =
-    "${baseUrl}/${version}-${buildNumber}/Ubuntu/Installer/x86_64/synology-drive-client-${buildNumber}.x86_64.deb";
-  meta = with lib; {
-    description =
-      "Desktop application to synchronize files and folders between the computer and the Synology Drive server.";
-    homepage = "https://www.synology.com/en-global/dsm/feature/drive";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ jcouyang ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
-  };
-  linux = stdenv.mkDerivation {
-
-    inherit pname version;
-
-    src = fetchurl {
-      url = debImage;
-      sha256 = "19fd2r39lb7bb6vkxfxyq0gp3l7pk5wy9fl0r7qwhym2jpi8yv6l";
-    };
-
-    nativeBuildInputs = [ autoPatchelfHook dpkg ];
-
-    buildInputs = [
-      xorg.libX11
-      glib
-      freetype
-      libxkbcommon
-      xorg.libICE
-      xorg.libXrender
-      xorg.libSM
-      fontconfig
-      pango
-      gtk3
-      dbus_libs
-      qt5.qtbase
-      qt5.qtx11extras
-    ];
-
-    unpackPhase = "true";
-
-    installPhase = ''
-      mkdir -p $out
-      dpkg -x $src $out
-      rm -rf $out/usr/lib/nautilus
-      rm -rf $out/opt/Synology/SynologyDrive/package/cloudstation/icon-overlay
-      cp -r $out/usr/bin $out/bin
-      runHook postInstall
-    '';
-
-    postInstall = ''
-      substituteInPlace $out/bin/synology-drive \
-        --replace /opt/Synology/SynologyDrive $out/opt/Synology/SynologyDrive \
-        --replace /opt/apps/com.synology.drive/files/Synology/SynologyDrive $out/opt/Synology/SynologyDrive
-    '';
-
-    dontWrapQtApps = true;
-
-  };
-  darwin = stdenv.mkDerivation {
-    inherit pname version;
-    src = fetchurl {
-      url = dmgImage;
-      sha256 = "1mlv8gxzivgxm59mw1pd63yq9d7as79ihm7166qyy0h0b0m04q2m";
-    };
-
-    nativeBuildInputs = [ cpio xar undmg ];
-
-    postUnpack = ''
-      xar -xf 'Install Synology Drive Client.pkg'
-      cd synology-drive.installer.pkg
-      gunzip -dc Payload | cpio -i
-    '';
-
-    sourceRoot = ".";
-
-    installPhase = ''
-      mkdir -p $out/Applications/
-      cp -R 'Synology Drive Client.app' $out/Applications/
-    '';
-
-  };
-in if stdenv.isDarwin then darwin else linux
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb639c15a76d..51e3d46bef57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27924,7 +27924,7 @@ with pkgs;
 
   dropbox-cli = callPackage ../applications/networking/dropbox/cli.nix { };
 
-  synology-drive-client = callPackage ../applications/networking/synology/drive.nix { };
+  synology-drive-client = callPackage ../applications/networking/synology-drive-client { };
 
   maestral = with python3Packages; toPythonApplication maestral;
 
