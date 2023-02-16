From: "R-VdP" <141248+R-VdP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashrom: 1.2.1 -> 1.3.0
Date: Thu, 16 Feb 2023 10:49:13 +0000
Message-ID: <216623.patch.0644dc474015@nixpkgs.nixlore.dev>
In-Reply-To: <216623@nixpkgs.nixlore.dev>
References: <216623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216623/commits/0644dc47401572c0cc7790a4d4ce28d6ad1e0800
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/flashrom/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
index b522499d7909..615cca201814 100644
--- a/pkgs/tools/misc/flashrom/default.nix
+++ b/pkgs/tools/misc/flashrom/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "flashrom";
-  version = "1.2.1";
+  version = "1.3.0";
 
   src = fetchurl {
     url = "https://download.flashrom.org/releases/flashrom-v${version}.tar.bz2";
-    hash = "sha256-iaf/W+sIyJuHlbvSU6UblFNUeoZMMXkzAilrVrvFbWU=";
+    hash = "sha256-oFMjRFPM0BLnnzRDvcxhYlz5e3/Xy0zdi/v/vosUliM=";
   };
 
   nativeBuildInputs = [ pkg-config installShellFiles ];
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional jlinkSupport libjaylink;
 
   postPatch = ''
-    substituteInPlace util/z60_flashrom.rules \
+    substituteInPlace util/flashrom_udev.rules \
       --replace "plugdev" "flashrom"
   '';
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional jlinkSupport "CONFIG_JLINK_SPI=yes";
 
   postInstall = ''
-    install -Dm644 util/z60_flashrom.rules $out/lib/udev/rules.d/flashrom.rules
+    install -Dm644 util/flashrom_udev.rules $out/lib/udev/rules.d/flashrom.rules
   '';
 
   meta = with lib; {
