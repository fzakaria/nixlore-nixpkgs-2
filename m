From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ida-free: init at 8.2.230124
Date: Wed, 22 Feb 2023 22:10:30 +0000
Message-ID: <217753.patch.7dcca128f13f@nixpkgs.nixlore.dev>
In-Reply-To: <217753@nixpkgs.nixlore.dev>
References: <217753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217753/commits/7dcca128f13f04bd79bac85716b5ddb5f5e1435a
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/ida-free/default.nix       | 122 ++++++++++++++++++
 .../tools/analysis/ida-free/srcs.json         |  14 ++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 138 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/ida-free/default.nix
 create mode 100644 pkgs/development/tools/analysis/ida-free/srcs.json

diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
new file mode 100644
index 000000000000..a7d73974af1a
--- /dev/null
+++ b/pkgs/development/tools/analysis/ida-free/default.nix
@@ -0,0 +1,122 @@
+{ lib
+, stdenv
+, fetchurl
+, libGL
+, zlib
+, libkrb5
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
+
+
+let
+  srcs = builtins.fromJSON (builtins.readFile ./srcs.json);
+in
+
+stdenv.mkDerivation rec {
+  pname = "ida-free";
+  version = "8.2.230124";
+
+  src = fetchurl {
+    inherit (srcs.${stdenv.system}) url sha256;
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
+    libkrb5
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
+  meta = with lib; {
+    description = "Freeware version of the world's smartest and most feature-full disassembler";
+    homepage = "https://hex-rays.com/ida-free/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ lourkeur ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    mainProgram = "ida64";
+  };
+}
diff --git a/pkgs/development/tools/analysis/ida-free/srcs.json b/pkgs/development/tools/analysis/ida-free/srcs.json
new file mode 100644
index 000000000000..3c5c81bcc558
--- /dev/null
+++ b/pkgs/development/tools/analysis/ida-free/srcs.json
@@ -0,0 +1,14 @@
+{
+  "x86_64-linux": {
+    "url": "https://out7.hex-rays.com/files/idafree82_linux.run",
+    "sha256": "17rbdfpq8al6vc2gp42g91asswzfnmy8j420b5n9a57xrpq9pk55"
+  },
+  "x86_64-darwin": {
+    "url": "https://out7.hex-rays.com/files/idafree82_mac.app.zip",
+    "sha256": "0apij27bp0m9l5v03x09fm2bya6agq0wca7gi3s187m0d869gkb0"
+  },
+  "aarch64-darwin": {
+    "url": "https://out7.hex-rays.com/files/arm_idafree82_mac.app.zip",
+    "sha256": "06j30qgy2wk1wkdbx1pjrc04ngqcqbp2vz8w7ysl14k67n8mcymp"
+  }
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
