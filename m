From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathpix-snipping-tool: init at 02.04.0002
Date: Tue, 21 Jul 2020 08:05:23 +0000
Message-ID: <93582.patch.f782214869f2@nixpkgs.nixlore.dev>
In-Reply-To: <93582@nixpkgs.nixlore.dev>
References: <93582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93582/commits/f782214869f2abb67ad31185fed6bfe5e4524115
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../math/mathpix-snipping-tool/default.nix    | 58 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/applications/science/math/mathpix-snipping-tool/default.nix

diff --git a/pkgs/applications/science/math/mathpix-snipping-tool/default.nix b/pkgs/applications/science/math/mathpix-snipping-tool/default.nix
new file mode 100644
index 000000000000..1f4f2de37f44
--- /dev/null
+++ b/pkgs/applications/science/math/mathpix-snipping-tool/default.nix
@@ -0,0 +1,58 @@
+{ stdenv, fetchurl, squashfsTools, makeWrapper, xorg, qt5 }:
+
+stdenv.mkDerivation rec {
+  pname = "mathpix-snipping-tool";
+  version = "02.04.0002";
+  rev = "155";
+
+  # for updates check: https://snapcraft.io/mathpix-snipping-tool
+  src = fetchurl {
+    url = "https://api.snapcraft.io/api/v1/snaps/download/jnlZEYdmdXGhh6oJTtMsawNGZzEWmMhk_${rev}.snap";
+    sha256 = "rUfjMRc4DZa3FTtAb2H9qAasTeKU4c6R8EWsg8gcUS4=";
+  };
+
+  buildInputs = [ squashfsTools makeWrapper ];
+
+  dontStrip = true;
+  dontPatchELF = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    unsquashfs "$src" 'usr/bin/mathpix-snipping-tool' 'meta/gui/mathpix-snipping-tool.desktop' 'meta/gui/icon.svg'
+    cd squashfs-root
+    runHook postUnpack
+  '';
+
+  libPath = stdenv.lib.makeLibraryPath [
+    qt5.qtbase
+    qt5.qtwebkit
+    qt5.qtx11extras
+    stdenv.cc.cc # libstdc++.so.6
+    xorg.libX11 # libX11.so.6
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    mv ./usr/* $out/
+
+    patchelf \
+      --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath $libPath \
+      $out/bin/mathpix-snipping-tool
+
+    wrapProgram $out/bin/mathpix-snipping-tool \
+      --set QT_QPA_PLATFORM_PLUGIN_PATH ${qt5.qtbase.bin}/lib/qt-*/plugins/platforms
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://mathpix.com/";
+    description = "Extract equations from PDFs or handwritten notes in seconds just by taking a screenshot.";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ offline ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c3a450031fa..3011556b60d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25151,6 +25151,8 @@ in
 
   lrs = callPackage ../development/libraries/science/math/lrs { };
 
+  mathpix-snipping-tool = callPackage ../applications/science/math/mathpix-snipping-tool { };
+
   m4ri = callPackage ../development/libraries/science/math/m4ri { };
 
   m4rie = callPackage ../development/libraries/science/math/m4rie { };
