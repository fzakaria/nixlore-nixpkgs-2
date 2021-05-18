From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] synology-drive-client: add synology drive
Date: Tue, 18 May 2021 10:56:47 +0000
Message-ID: <123493.patch.078e96766fed@nixpkgs.nixlore.dev>
In-Reply-To: <123493@nixpkgs.nixlore.dev>
References: <123493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123493/commits/078e96766fed781cfc599533f6b53514d0f256a8
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../synology-drive-client/default.nix         | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/applications/networking/synology-drive-client/default.nix

diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
new file mode 100644
index 000000000000..208ee1744643
--- /dev/null
+++ b/pkgs/applications/networking/synology-drive-client/default.nix
@@ -0,0 +1,79 @@
+{
+  stdenv
+, xorg
+, glib
+, freetype
+, libxkbcommon
+, fontconfig
+, pango
+, gtk3
+, gtk2-x11
+, gcc-unwrapped
+, dbus_libs
+, qt5
+, autoPatchelfHook
+, dpkg
+, fetchurl
+, lib
+}:
+
+stdenv.mkDerivation {
+  pname = "synology-drive-client";
+  
+  version = "2.0.4";
+
+  srcs = [
+    (fetchurl {
+      url = "http://archive.ubuntu.com/ubuntu/pool/universe/q/qtlocation-opensource-src/libqt5positioning5_5.15.2+dfsg-2_amd64.deb";
+      sha256 = "01f9qgqkd6m3idr5f0w2k5cl9sjk7617fzp023d0qfnsw661wy56";
+    })
+    (fetchurl {
+      url = "https://global.download.synology.com/download/Utility/SynologyDriveClient/2.0.4-11112/Ubuntu/Installer/x86_64/synology-drive-client-11112.x86_64.deb";
+      sha256 = "0q9zyf98zw75j0yfwidqmc7jwf2zhg942xsqvkxxdqlrncmb4g01";
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    xorg.libX11
+    glib
+    freetype
+    libxkbcommon
+    xorg.libICE
+    xorg.libXrender
+    xorg.libSM
+    fontconfig
+    pango
+    gtk3
+    gtk2-x11
+    gcc-unwrapped
+    dbus_libs
+    qt5.qtbase
+    qt5.qtx11extras
+  ];
+
+  unpackPhase = "true";
+
+  installPhase = ''
+    mkdir -p $out
+    for _src in $srcs; do
+      dpkg -x $_src $out
+    done
+    rm -rf $out/usr/lib/nautilus
+    rm -rf $out/opt/Synology/SynologyDrive/package/cloudstation/icon-overlay
+    cp -r $out/usr/bin $out/bin
+  '';
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "Desktop application to synchronize files and folders between the computer and the Synology Drive server to access, browse, and share files via file browser";
+    homepage = "https://www.synology.com/en-global/dsm/feature/drive";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 544d2f71825a..35c3338ad161 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26029,6 +26029,8 @@ in
 
   sxiv = callPackage ../applications/graphics/sxiv { };
 
+  synology-drive-client = callPackage ../applications/networking/synology-drive-client { };
+
   resilio-sync = callPackage ../applications/networking/resilio-sync { };
 
   dropbox = callPackage ../applications/networking/dropbox { };
