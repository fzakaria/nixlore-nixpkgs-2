From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] clash-geoip: use new update script
Date: Fri, 09 Dec 2022 10:19:22 +0000
Message-ID: <205275.patch.62fa8fe959b5@nixpkgs.nixlore.dev>
In-Reply-To: <205275@nixpkgs.nixlore.dev>
References: <205275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205275/commits/62fa8fe959b53d021fe549e0b6665aab5d40a48d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/clash-geoip/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/clash-geoip/default.nix b/pkgs/data/misc/clash-geoip/default.nix
index f98e286bb2e0..8c9a288b6c6a 100644
--- a/pkgs/data/misc/clash-geoip/default.nix
+++ b/pkgs/data/misc/clash-geoip/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenvNoCC, fetchurl }:
+{ lib, stdenvNoCC, fetchurl, nix-update-script }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "clash-geoip";
@@ -18,7 +18,11 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = pname;
+    };
+  };
 
   meta = with lib; {
     description = "A GeoLite2 data created by MaxMind";
