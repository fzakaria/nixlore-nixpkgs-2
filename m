From: =?utf-8?q?Joel_H=C3=B6ner?= <joel@zyantific.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ida-free: init at 8.1.0.221006
Date: Wed, 16 Nov 2022 20:10:09 +0000
Message-ID: <201544.patch.b19a2842ceed@nixpkgs.nixlore.dev>
In-Reply-To: <201544@nixpkgs.nixlore.dev>
References: <201544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201544/commits/b19a2842ceed53d9d96f4e0f3daebacaeb0ce22f
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ida-free/default.nix | 117 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   2 +
 2 files changed, 119 insertions(+)
 create mode 100644 pkgs/applications/misc/ida-free/default.nix

diff --git a/pkgs/applications/misc/ida-free/default.nix b/pkgs/applications/misc/ida-free/default.nix
new file mode 100644
index 000000000000..0623a06ffe35
--- /dev/null
+++ b/pkgs/applications/misc/ida-free/default.nix
@@ -0,0 +1,117 @@
+{ lib
+, stdenv
+, fetchurl
+, libGL
+, zlib
+, libxkbcommon
+, glib
+, makeWrapper
+, xorg
+, dbus
+, fontconfig
+, freetype
+, makeDesktopItem
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ida-free";
+  version = "8.1.0.221006";
+
+  src =
+    if stdenv.hostPlatform.system != "x86_64-linux" then throw "unsupported platform"
+    else
+      fetchurl {
+        urls = [
+          "https://out7.hex-rays.com/files/idafree81_linux.run"
+          "https://web.archive.org/web/20221020093306if_/https://out7.hex-rays.com/files/idafree81_linux.run"
+        ];
+        sha256 = "E9CQ7kcIhNNlZ3Wwk1gmZBhrrueAT//R5un54W2bWeU=";
+      };
+
+  icon = fetchurl {
+    urls = [
+      "https://www.hex-rays.com/products/ida/news/8_1/images/icon_free.png"
+      "https://web.archive.org/web/20221105181231if_/https://hex-rays.com/products/ida/news/8_1/images/icon_free.png"
+    ];
+    sha256 = "sha256-widkv2VGh+eOauUK/6Sz/e2auCNFAsc8n9z0fdrSnW0=";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = "ida64";
+    icon = icon;
+    comment = "Freeware version of the world's smartest and most feature-full disassembler";
+    desktopName = "IDA Free";
+    genericName = "Interactive Disassembler";
+    categories = [ "Development" ];
+  };
+
+  ldLibraryPath = lib.makeLibraryPath [
+    stdenv.cc.cc
+    zlib
+    glib
+    xorg.libXi
+    xorg.libxcb
+    xorg.libXrender
+    xorg.libXau
+    xorg.libX11
+    xorg.libSM
+    xorg.libICE
+    xorg.libXext
+    xorg.xcbutilwm
+    xorg.xcbutilimage
+    xorg.xcbutilkeysyms
+    xorg.xcbutilrenderutil
+    libxkbcommon
+    dbus
+    fontconfig
+    freetype
+    libGL
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+  dontStrip = true;
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    IDADIR=$out/opt/${pname}
+
+    install -d $IDADIR $out/bin $out/share/applications
+
+    # Invoke the installer with the dynamic loader directly, avoiding the need
+    # to copy it to fix permissions and patch the executable.
+    $(cat $NIX_CC/nix-support/dynamic-linker) ${src} \
+      --mode unattended --prefix $IDADIR --installpassword ""
+
+    rm $IDADIR/[Uu]ninstall*
+
+    for bb in ida64 assistant; do
+      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $IDADIR/$bb
+    done
+
+    wrapProgram \
+      $IDADIR/ida64 \
+      --set LD_LIBRARY_PATH "$IDADIR:${ldLibraryPath}" \
+      --set QT_PLUGIN_PATH "$IDADIR/plugins/platforms"
+
+    ln -s $IDADIR/ida64 $out/bin/ida64
+
+    cp $desktopItem/share/applications/* $out/share/applications
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Freeware version of the world's smartest and most feature-full disassembler";
+    homepage = "https://hex-rays.com/ida-free/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ athre0z ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "ida64";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2505d9bdb97..90f1ef093bea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2770,6 +2770,8 @@ with pkgs;
 
   hwi = with python3Packages; toPythonApplication hwi;
 
+  ida-free = callPackage ../applications/misc/ida-free { };
+
   ili2c = callPackage ../tools/misc/ili2c { };
 
   imagelol = callPackage ../tools/compression/imagelol { };
