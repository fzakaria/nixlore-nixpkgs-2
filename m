From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] synology-drive-client: init at 3.0.2
Date: Fri, 05 Nov 2021 06:25:13 +0000
Message-ID: <144706.patch.783f1473a35f@nixpkgs.nixlore.dev>
In-Reply-To: <144706@nixpkgs.nixlore.dev>
References: <144706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144706/commits/783f1473a35f1526913da833706afeae6a70b442
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 10 +++
 .../networking/synology/drive.nix             | 89 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 101 insertions(+)
 create mode 100644 pkgs/applications/networking/synology/drive.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 35823b3ca602..784a4be79e7e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5197,6 +5197,16 @@
     githubId = 938744;
     name = "John Chadwick";
   };
+  jcouyang = {
+    email = "oyanglulu@gmail.com";
+    github = "jcouyang";
+    githubId = 1235045;
+    name = "Jichao Ouyang";
+    keys = [{
+      longkeyid = "rsa2048/0xDA8B833B52604E63";
+      fingerprint = "A506 C38D 5CC8 47D0 DF01  134A DA8B 833B 5260 4E63";
+    }];
+  };
   jcumming = {
     email = "jack@mudshark.org";
     github = "jcumming";
diff --git a/pkgs/applications/networking/synology/drive.nix b/pkgs/applications/networking/synology/drive.nix
new file mode 100644
index 000000000000..4ec5e1318253
--- /dev/null
+++ b/pkgs/applications/networking/synology/drive.nix
@@ -0,0 +1,89 @@
+{ pkgs }:
+with pkgs;
+let
+  pname = "synology-drive-client";
+  buildNumber = "12682";
+  version = "3.0.2";
+  baseUrl = "https://global.download.synology.com/download/Utility/SynologyDriveClient";
+  dmgImage =
+    "${baseUrl}/${version}-${buildNumber}/Mac/Installer/synology-drive-client-${buildNumber}.dmg";
+  debImage =
+    "${baseUrl}/${version}-${buildNumber}/Ubuntu/Installer/x86_64/synology-drive-client-${buildNumber}.x86_64.deb";
+  meta = with lib; {
+    description =
+      "Desktop application to synchronize files and folders between the computer and the Synology Drive server.";
+    homepage = "https://www.synology.com/en-global/dsm/feature/drive";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ jcouyang ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+  };
+  linux = stdenv.mkDerivation {
+
+    inherit pname version;
+
+    src = fetchurl {
+        url = debImage;
+        sha256 = "19fd2r39lb7bb6vkxfxyq0gp3l7pk5wy9fl0r7qwhym2jpi8yv6l";
+      };
+
+    nativeBuildInputs = [ autoPatchelfHook dpkg ];
+
+    buildInputs = [
+      xorg.libX11
+      glib
+      freetype
+      libxkbcommon
+      xorg.libICE
+      xorg.libXrender
+      xorg.libSM
+      fontconfig
+      pango
+      gtk3
+      dbus_libs
+      qt5.qtbase
+      qt5.qtx11extras
+    ];
+
+    unpackPhase = "true";
+
+    installPhase = ''
+      mkdir -p $out
+      dpkg -x $src $out
+      rm -rf $out/usr/lib/nautilus
+      rm -rf $out/opt/Synology/SynologyDrive/package/cloudstation/icon-overlay
+      cp -r $out/usr/bin $out/bin
+      runHook postInstall
+    '';
+    
+    postInstall = ''
+      substituteInPlace $out/bin/synology-drive \
+        --replace /opt/Synology/SynologyDrive $out/opt/Synology/SynologyDrive
+    '';
+    
+    dontWrapQtApps = true;
+
+  };
+  darwin = stdenv.mkDerivation {
+    inherit pname version;
+    src = fetchurl {
+      url = dmgImage;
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
+
+  };
+in if stdenv.isDarwin then darwin else linux
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c403d33634ef..eb639c15a76d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27924,6 +27924,8 @@ with pkgs;
 
   dropbox-cli = callPackage ../applications/networking/dropbox/cli.nix { };
 
+  synology-drive-client = callPackage ../applications/networking/synology/drive.nix { };
+
   maestral = with python3Packages; toPythonApplication maestral;
 
   maestral-gui = libsForQt5.callPackage ../applications/networking/maestral-qt { };
