From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/i2pd: take clarifications back
Date: Thu, 16 Feb 2023 14:18:41 +0000
Message-ID: <216642.patch.15c3f844d123@nixpkgs.nixlore.dev>
In-Reply-To: <216642@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642/commits/15c3f844d123fe3b27a5260e70f3c110c0c6aebb
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 90012254c6e3..d9141b698440 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -18,7 +18,7 @@ let
   optionalEmptyList = o: l: optional ([] != l) (lstOpt o l);
 
   mkEnableTrueOption = name: mkEnableOption (lib.mdDoc name) // { default = true; };
-  
+
   typeMaps = {
     signatureType = {
       "ECDSA-P256" = 1;
@@ -117,7 +117,7 @@ let
     };
     explicitPeers = mkOption {
       type = with types; nullOr str;
-      description = lib.mdDoc "List of b64 addresses of peers to use.";
+      description = lib.mdDoc "List of comma-separated b64 addresses of peers to use.";
       default = null;
     };
     signatureType = mkOption {
@@ -150,12 +150,12 @@ let
     };
     i2cp.leaseSetClient.dh.nnn = mkOption {
       type = with types; nullOr str;
-      description = lib.mdDoc "Client name:client's public DH in base64.";
+      description = lib.mdDoc "Client name:client's public DH in base64, for authentication type DH.";
       default = null;
     };
     i2cp.leaseSetClient.psk.nnn = mkOption {
       type = with types; nullOr str;
-      description = lib.mdDoc "Client name:client's PSK in base64.";
+      description = lib.mdDoc "Client name:client's PSK in base64, for authentication type PSK.";
       default = null;
     };
     destination = mkOption {
