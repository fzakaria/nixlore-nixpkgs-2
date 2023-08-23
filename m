From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rpi-imager: disable telemetry by default
Date: Wed, 23 Aug 2023 13:06:28 +0000
Message-ID: <250972.patch.4fce50f63b7a@nixpkgs.nixlore.dev>
In-Reply-To: <250972@nixpkgs.nixlore.dev>
References: <250972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250972/commits/4fce50f63b7af54c42cab0993e084c32cac0b892
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rpi-imager/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/misc/rpi-imager/default.nix b/pkgs/tools/misc/rpi-imager/default.nix
index d62c88716905b..61ca001563f59 100644
--- a/pkgs/tools/misc/rpi-imager/default.nix
+++ b/pkgs/tools/misc/rpi-imager/default.nix
@@ -13,6 +13,7 @@
 , qtquickcontrols2
 , qtgraphicaleffects
 , nix-update-script
+, enableTelemetry ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -32,6 +33,12 @@ stdenv.mkDerivation rec {
     wrapQtAppsHook
   ];
 
+  # Disable telemetry and update check.
+  cmakeFlags = lib.optionals (!enableTelemetry) [
+    "-DENABLE_CHECK_VERSION=OFF"
+    "-DENABLE_TELEMETRY=OFF"
+  ];
+
   buildInputs = [
     curl
     libarchive
