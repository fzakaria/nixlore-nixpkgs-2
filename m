From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ida-free: init at 8.2.230124
Date: Mon, 13 Feb 2023 10:44:38 +0000
Message-ID: <216145.patch.c308fb5c1f6b@nixpkgs.nixlore.dev>
In-Reply-To: <216145@nixpkgs.nixlore.dev>
References: <216145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216145/commits/c308fb5c1f6babfbb9753b0e8bcfd799e94a06a2
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/ida-free/default.nix       | 115 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 117 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/ida-free/default.nix

diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
new file mode 100644
index 000000000000..6add0fb2c560
--- /dev/null
+++ b/pkgs/development/tools/analysis/ida-free/default.nix
@@ -0,0 +1,115 @@
+{ lib
+, stdenv
+, fetchurl
+, libGL
+, zlib
+, libsecret
+, libunwind
+, libxkbcommon
+, glib
+, makeWrapper
+, openssl
+, xorg
+, dbus
+, fontconfig
+, freetype
+, makeDesktopItem
+}:
+stdenv.mkDerivation rec {
+  pname = "ida-free";
+  version = "8.2.230124";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20230213091148if_/https://out7.hex-rays.com/files/idafree82_linux.run";
+    sha256 = "sha256-pcyb8M39FJVsWUAQiXy17nOtVUhPkPsE24YqhK9rK58=";
+  };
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
+    libsecret
+    libunwind
+    libxkbcommon
+    openssl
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
+      wrapProgram \
+        $IDADIR/$bb \
+        --set LD_LIBRARY_PATH "$IDADIR:${ldLibraryPath}" \
+        --set QT_PLUGIN_PATH "$IDADIR/plugins/platforms"
+    done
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
+    maintainers = with lib.maintainers; [ lourkeur ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "ida64";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91450b149754..c9981b76ed7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17940,6 +17940,8 @@ with pkgs;
 
   iconnamingutils = callPackage ../development/tools/misc/icon-naming-utils { };
 
+  ida-free = callPackage ../development/tools/analysis/ida-free { };
+
   ikos = callPackage ../development/tools/analysis/ikos {
     inherit (llvmPackages_9) stdenv clang llvm;
   };
