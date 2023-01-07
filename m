From: "Vincent Haupert" <vincent@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-kyocera: build reversed `rastertokpsl` from source, add models
Date: Sat, 07 Jan 2023 21:17:53 +0000
Message-ID: <209561.patch.db77ed08e036@nixpkgs.nixlore.dev>
In-Reply-To: <209561@nixpkgs.nixlore.dev>
References: <209561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209561/commits/db77ed08e0361ab3d7af91c08df80089770ca911
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled binary `rastertokpsl` started to segfault when invoked by
CUPS. Someone [1] took the effort and reversed it to provide a free and
working replacement. The commit switches to this implementation.

Additionally, the commit now fetches the PPD files from another source
(which I maintain, although there's hardly anything to maintain). This
adds support for additional KPSL printers.

Tested using FS-1061DN.

[1] https://github.com/sv99/rastertokpsl-re
---
 pkgs/misc/cups/drivers/kyocera/default.nix    | 68 ++++++++++---------
 .../cups/drivers/kyocera/rastertokpsl.nix     | 42 ++++++++++++
 2 files changed, 77 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/misc/cups/drivers/kyocera/rastertokpsl.nix

diff --git a/pkgs/misc/cups/drivers/kyocera/default.nix b/pkgs/misc/cups/drivers/kyocera/default.nix
index cd435bc49662..d9d598e9b9a6 100644
--- a/pkgs/misc/cups/drivers/kyocera/default.nix
+++ b/pkgs/misc/cups/drivers/kyocera/default.nix
@@ -1,46 +1,34 @@
-{ lib
-, stdenv
-, cups
-, fetchzip
+{ stdenv
+, lib
+, fetchFromGitHub
 , patchPpdFilesHook
+, callPackage
 }:
-
 let
-  platform =
-    if stdenv.hostPlatform.system == "x86_64-linux" then "64bit"
-    else if stdenv.hostPlatform.system == "i686-linux" then "32bit"
-         else throw "Unsupported system: ${stdenv.hostPlatform.system}";
-
-  libPath = lib.makeLibraryPath [ cups ];
+  rastertokpsl = callPackage ./rastertokpsl.nix { };
 in
-
 stdenv.mkDerivation {
   pname = "cups-kyocera";
-  version = "1.1203";
-
-  dontPatchELF = true;
-  dontStrip = true;
+  version = "1.1203"; # version found in PPDs
 
-  src = fetchzip {
-    url = "https://web.archive.org/web/20220709011705/https://cdn.kyostatics.net/dlc/ru/driver/all/linuxdrv_1_1203_fs-1x2xmfp.-downloadcenteritem-Single-File.downloadcenteritem.tmp/LinuxDrv_1.1203_FS-1x2xMFP.zip";
-    sha256 = "0z1pbgidkibv4j21z0ys8cq1lafc6687syqa07qij2qd8zp15wiz";
+  src = fetchFromGitHub {
+    owner = "veehaitch";
+    repo = "kyocera-fs-1xxx";
+    rev = "6f730d95b60b9249b02375525e9a58291ee89133";
+    hash = "sha256-wcY4/J2nhVnVWPzBUXSiM4shw8hL7+thbd7FVvxvEPE=";
   };
 
   nativeBuildInputs = [ patchPpdFilesHook ];
 
+  buildInputs = [ rastertokpsl ];
+
+  dontBuild = true;
+
   installPhase = ''
     runHook preInstall
 
-    tar -xvf ${platform}/Global/English.tar.gz
-    install -Dm755 English/rastertokpsl $out/lib/cups/filter/rastertokpsl
-    patchelf \
-      --set-rpath ${libPath} \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      $out/lib/cups/filter/rastertokpsl
-
-    mkdir -p $out/share/cups/model/Kyocera
-    cd English
-    cp *.ppd $out/share/cups/model/Kyocera
+    mkdir -p "$out/share/cups/model/Kyocera"
+    install *.ppd "$out/share/cups/model/Kyocera/"
 
     runHook postInstall
   '';
@@ -48,11 +36,25 @@ stdenv.mkDerivation {
   ppdFileCommands = [ "rastertokpsl" ];
 
   meta = with lib; {
-    description = "CUPS drivers for several Kyocera FS-{1020,1025,1040,1060,1120,1125} printers";
-    homepage = "https://www.kyoceradocumentsolutions.ru/index/service_support/download_center.false.driver.FS1040._.EN.html#";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    description = "CUPS drivers for several Kyocera FS-1xxx KPSL GDI printers";
+    longDescription = ''
+      Supported models include:
+      - FS-1020MFP
+      - FS-1025MFP
+      - FS-1040
+      - FS-1041
+      - FS-1060DN
+      - FS-1061DN
+      - FS-1120MFP
+      - FS-1125MFP
+      - FS-1220MFP
+      - FS-1320MFP
+      - FS-1325MFP
+    '';
+    homepage = "https://global.kyocera.com";
+    # Kyocera allows unmodified redistribution of the PPDs but we patch them
     license = licenses.unfree;
-    maintainers = [ maintainers.vanzef ];
+    maintainers = with maintainers; [ vanzef veehaitch ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/misc/cups/drivers/kyocera/rastertokpsl.nix b/pkgs/misc/cups/drivers/kyocera/rastertokpsl.nix
new file mode 100644
index 000000000000..5f9eff5ba4e1
--- /dev/null
+++ b/pkgs/misc/cups/drivers/kyocera/rastertokpsl.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, cups
+}:
+stdenv.mkDerivation {
+  pname = "rastertokpsl";
+  version = "2019-12-19";
+
+  src = fetchFromGitHub {
+    owner = "sv99";
+    repo = "rastertokpsl-re";
+    rev = "84dcb2bc0d9a6797eedcd56f2e603dde2fbbf290";
+    hash = "sha256-qPBZ0qKnY14rTaNa6vjyVB8c0aaXDSewia4n1a6xoyg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ cups ];
+
+  installPhase = ''
+    runHook preInstall
+
+    pushd ..
+
+    install -d "$out/bin"
+    install -m 755 bin/rastertokpsl-re "$out/bin/rastertokpsl"
+
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Reverse-engineered Kyocera KPSL CUPS filter for various GDI printers";
+    homepage = "https://github.com/sv99/rastertokpsl-re";
+    license = licenses.asl20;
+    maintainers = [ maintainers.veehaitch ];
+    platforms = platforms.linux;
+  };
+}
