From: "R-VdP" <141248+R-VdP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashrom: enable meson build
Date: Thu, 26 Jan 2023 18:47:12 +0000
Message-ID: <212818.patch.1a3cdea8cca7@nixpkgs.nixlore.dev>
In-Reply-To: <212818@nixpkgs.nixlore.dev>
References: <212818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212818/commits/1a3cdea8cca7ef3bbd27c171222bc8848a8f6fb7
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to build the flashrom plugin for fwupd.
---
 pkgs/tools/misc/flashrom/default.nix | 41 ++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
index b522499d7909..8625e88d9731 100644
--- a/pkgs/tools/misc/flashrom/default.nix
+++ b/pkgs/tools/misc/flashrom/default.nix
@@ -1,4 +1,5 @@
-{ fetchurl
+{ cmocka
+, fetchurl
 , fetchpatch
 , stdenv
 , installShellFiles
@@ -6,6 +7,8 @@
 , libftdi1
 , libjaylink
 , libusb1
+, meson
+, ninja
 , pciutils
 , pkg-config
 , jlinkSupport ? false
@@ -20,20 +23,36 @@ stdenv.mkDerivation rec {
     hash = "sha256-iaf/W+sIyJuHlbvSU6UblFNUeoZMMXkzAilrVrvFbWU=";
   };
 
-  nativeBuildInputs = [ pkg-config installShellFiles ];
-  buildInputs = [ libftdi1 libusb1 pciutils ]
-    ++ lib.optional jlinkSupport libjaylink;
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    installShellFiles
+  ];
 
-  postPatch = ''
-    substituteInPlace util/z60_flashrom.rules \
-      --replace "plugdev" "flashrom"
-  '';
+  buildInputs = [
+    cmocka
+    libftdi1
+    libusb1
+    pciutils
+  ] ++ lib.optional jlinkSupport libjaylink;
 
-  makeFlags = [ "PREFIX=$(out)" "libinstall" ]
-    ++ lib.optional jlinkSupport "CONFIG_JLINK_SPI=yes";
+  # These options were reworked in the 1.3.0 release,
+  # we'd instead say something like:
+  #   let programmers = lib.concatStringsSep "," ([ "auto" ] ++ optional jlinkSupport [ "_jlink_" ];
+  #   in "-Dprogrammer=${programmers};"
+  mesonFlags = [
+    (lib.strings.mesonBool "-Dconfig_jlink_spi" jlinkSupport)
+  ];
 
   postInstall = ''
-    install -Dm644 util/z60_flashrom.rules $out/lib/udev/rules.d/flashrom.rules
+    if [ -f $src/util/flashrom_udev.rules ]; then
+      install -Dm644 $src/util/flashrom_udev.rules $out/lib/udev/rules.d/flashrom.rules
+    else
+      install -Dm644 $src/util/z60_flashrom.rules $out/lib/udev/rules.d/flashrom.rules
+    fi
+    substituteInPlace $out/lib/udev/rules.d/flashrom.rules \
+      --replace "plugdev" "flashrom"
   '';
 
   meta = with lib; {
