From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixed
Date: Tue, 21 Feb 2023 21:13:24 +0000
Message-ID: <217564.patch.75c706b36cd5@nixpkgs.nixlore.dev>
In-Reply-To: <217564@nixpkgs.nixlore.dev>
References: <217564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217564/commits/75c706b36cd51cdc902681b976d36b5df4ef0c86
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/qhyccd_sdk/default.nix | 89 ++++++++++++-------
 1 file changed, 59 insertions(+), 30 deletions(-)

diff --git a/pkgs/os-specific/linux/qhyccd_sdk/default.nix b/pkgs/os-specific/linux/qhyccd_sdk/default.nix
index 106dabac7d43..75ff40f614f6 100644
--- a/pkgs/os-specific/linux/qhyccd_sdk/default.nix
+++ b/pkgs/os-specific/linux/qhyccd_sdk/default.nix
@@ -1,34 +1,72 @@
 # This package provides the QHYCCD SDK, which is intended for non-commercial use only.
-
-{ lib
-, stdenv
-, libusb1
-, fxload
-, fetchurl
-, makeWrapper
+{
+  lib,
+  stdenv,
+  fxload,
+  fetchurl,
+  makeWrapper,
 }:
-
 stdenv.mkDerivation rec {
   pname = "qhyccd_sdk";
-  version = "23.01.11";
-  linux64Sha256 = "3y26mskckf58fnl0l0zbs2v9l3z7kx1xjhxbm61p3qgr3dpzahfw";
-  arm64Sha256 = "1qgjmdhqiz9bjf7v58yblcvh8s27w2nzd1z7vynhvrsscg8fv9n6";
+  version = "23.09.06";
+  linux64Sha256 = "17ayxxf5wk2k14jyry3c5m5mwnyh9r0ykyh8iaxdlsk9dzjw0chp";
+  arm64Sha256 = "1ag70zpzqp6dp0rvz974vsnfyll7jvwq69s1hai3v2chvywllhs5";
+
+  dontConfigure = true;
+  dontPatch = true;
+  dontPatchELF = true;
+
+  strippedVersion = builtins.replaceStrings ["."] [""] version;
 
-  archSuffix = if stdenv.system == "aarch64-linux" then "Arm64" else "linux64";
-  strippedVersion = builtins.replaceStrings [ "." "" ] version;
+  archSuffix =
+    if stdenv.system == "aarch64-linux"
+    then "Arm64"
+    else "linux64";
+
+  archSha256 =
+    if stdenv.system == "aarch64-linux"
+    then arm64Sha256
+    else linux64Sha256;
 
   src = fetchurl {
-    url = "https://www.qhyccd.com/file/repository/publish/SDK/${version}/sdk_${archSuffix}_${strippedVersion}.tgz";
-    sha256 = if stdenv.system == "aarch64-linux" then arm64Sha256 else linux64Sha256;
+    url = "https://www.qhyccd.com/file/repository/publish/SDK/${strippedVersion}/sdk_${archSuffix}_${version}.tgz";
+    sha256 = archSha256;
   };
 
-  buildInputs = [ makeWrapper ];
+  buildInput = [makeWrapper];
+  # builder = ''./install.sh'';
+
+  buildPhase = ''
+    chmod +x ./install.sh
+    chmod +x ./distclean.sh
+    chmod +x ./uninstall.sh
+
+    mkdir -p $out/sbin
+
+    substituteInPlace ./install.sh ./distclean.sh ./uninstall.sh \
+      --replace /lib/udev $out/lib/udev \
+      --replace /etc/udev $out/etc/udev \
+      --replace "cp -a sbin/fxload" "# cp -a /sbin/fxload" \
+      --replace /usr/local $out/usr/local \
+      --replace /lib/firmware $out/lib/firmware \
+      --replace /usr/share/usb $out/usr/share/usb \
+      --replace ldconfig '# ldconfig'
+
+      # udev rules
+      #option 1: services.udev.packages = [ pkgs.qhyccd_sdk ];
+
+      echo -################
+      cat ./install.sh # grep sbin
+      echo -################
+  '';
 
   installPhase = ''
-    tar xf ${src}
-    cd sdk_${archSuffix}_${version}
-    sudo ./distclean.sh
-    sudo ./install.sh
+    ln -s ${fxload}/bin/fxload $out/sbin/fxload
+      echo -################
+    source ./install.sh
+    echo ou2
+    ls -la $out
+    echo -################
   '';
 
   uninstallPhase = ''
@@ -36,21 +74,12 @@ stdenv.mkDerivation rec {
     sudo ./uninstall.sh
   '';
 
-  shellHook = ''
-    echo "Entering QHYCCD SDK shell..."
-
-    installPhase
-
-    # Run the uninstall script when exiting the shell
-    trap "sudo ./uninstall.sh" EXIT
-  '';
-
   meta = with lib; {
     homepage = "https://www.qhyccd.com/html/prepub/log_en.html";
     description = "A software development kit for interfacing with QHYCCD astronomy cameras, including libraries and sample code. Non-commercial use only.";
     platforms = platforms.linux;
     license = licenses.unfree;
     requireAllowUnfree = true;
-    maintainers = with maintainers; [ realsnick ];
+    maintainers = with maintainers; [realsnick];
   };
 }
