From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] deconz: add NixOS test to passthru.tests
Date: Sun, 17 Sep 2023 18:21:51 +0000
Message-ID: <255726.patch.410df7e7608d@nixpkgs.nixlore.dev>
In-Reply-To: <255726@nixpkgs.nixlore.dev>
References: <255726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255726/commits/410df7e7608d16b8c42a1138f83f4cf5d4126349
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/deconz/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/deconz/default.nix b/pkgs/servers/deconz/default.nix
index 0b0d9840f016..7f5d60b153f8 100644
--- a/pkgs/servers/deconz/default.nix
+++ b/pkgs/servers/deconz/default.nix
@@ -11,6 +11,7 @@
 , makeWrapper
 , gzip
 , gnutar
+, nixosTests
 }:
 
 stdenv.mkDerivation rec {
@@ -73,6 +74,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru = {
+    tests = { inherit (nixosTests) deconz; };
+  };
+
   meta = with lib; {
     description = "Manage Zigbee network with ConBee, ConBee II or RaspBee hardware";
     homepage = "https://www.dresden-elektronik.com/wireless/software/deconz.html";
