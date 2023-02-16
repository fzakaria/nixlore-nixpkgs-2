From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/i2pd: replace raw indexing with enumeration
Date: Thu, 16 Feb 2023 14:18:40 +0000
Message-ID: <216642.patch.44d51e8f4fa3@nixpkgs.nixlore.dev>
In-Reply-To: <216642@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642/commits/44d51e8f4fa3aebbb242f37fe4158e6afdbf6338
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 78 ++++++++++++++++------
 1 file changed, 56 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index ae5bd0e1ce84..90012254c6e3 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -18,6 +18,32 @@ let
   optionalEmptyList = o: l: optional ([] != l) (lstOpt o l);
 
   mkEnableTrueOption = name: mkEnableOption (lib.mdDoc name) // { default = true; };
+  
+  typeMaps = {
+    signatureType = {
+      "ECDSA-P256" = 1;
+      "ECDSA-P384" = 2;
+      "ECDSA-P521" = 3;
+      "ED25519-SHA512" = 7;
+      "GOSTR3410-A-GOSTR3411-256" = 9;
+      "GOSTR3410-TC26-A-GOSTR3411-512" = 10;
+      "RED25519-SHA512" = 11;
+    };
+    i2cp.leaseSetType = {
+      "standard" = 3;
+      "encrypted" = 5;
+    };
+    i2cp.leaseSetEncType = {
+      "ELGAMAL" = 0;
+      "ECIES_P256_SHA256_AES256CBC" = 1;
+      "ECIES_X25519_AEAD" = 4;
+    };
+    i2cp.leaseSetAuthType = {
+      "none" = 0;
+      "DH" = 1;
+      "PSK" = 2;
+    };
+  };
 
   mkEndpointOpt = name: addr: port: {
     enable = mkEnableOption (lib.mdDoc name);
@@ -79,7 +105,7 @@ let
       # This option is defined here because exploratory tunnels (in main config) do not support it
       lengthVariance = mkOption {
         type = types.int;
-        description = lib.mdDoc "Random number of hops to add or subtract to an ${name} tunnel between -3 and 3";
+        description = lib.mdDoc "Random number of hops to add or subtract to an ${name} tunnel.";
         default = 0;
       };
     };
@@ -91,22 +117,25 @@ let
     };
     explicitPeers = mkOption {
       type = with types; nullOr str;
-      description = lib.mdDoc "List of comma-separated b64 addresses of peers to use.";
+      description = lib.mdDoc "List of b64 addresses of peers to use.";
       default = null;
     };
     signatureType = mkOption {
-      type = with types; nullOr int;
-      description = lib.mdDoc "Signature type for new keys.";
+      type = with types; nullOr (enum (builtins.attrNames typeMaps.signatureType));
+      description = lib.mdDoc ''
+        Signature type for new keys.
+        `ED25519-SHA512` is default.
+        `RED25519-SHA512` is adviced for encrypted leaseset.'';
       default = null;
     };
     i2cp.leaseSetType = mkOption {
-      type = with types; nullOr int;
-      description = lib.mdDoc "Type of LeaseSet to be sent. 3 - standard, 5 - encrypted.";
+      type = with types; nullOr (enum (builtins.attrNames typeMaps.i2cp.leaseSetType));
+      description = lib.mdDoc "Type of LeaseSet to be sent.";
       default = null;
     };
     i2cp.leaseSetEncType = mkOption {
-      type = with types; nullOr str;
-      description = lib.mdDoc "Comma separated encryption types to be used in LeaseSet type 3 or 5.";
+      type = with types; nullOr (listOf (enum (builtins.attrNames typeMaps.i2cp.leaseSetEncType)));
+      description = lib.mdDoc "List of LeaseSet encryption types.";
       default = null;
     };
     i2cp.leaseSetPrivKey = mkOption {
@@ -115,18 +144,18 @@ let
       default = null;
     };
     i2cp.leaseSetAuthType = mkOption {
-      type = with types; nullOr int;
-      description = lib.mdDoc "Authentication type for encrypted LeaseSet. 0 - no authentication, 1 - DH, 2 - PSK.";
+      type = with types; nullOr (enum (builtins.attrNames typeMaps.i2cp.leaseSetAuthType));
+      description = lib.mdDoc "Authentication type for encrypted LeaseSet.";
       default = null;
     };
     i2cp.leaseSetClient.dh.nnn = mkOption {
       type = with types; nullOr str;
-      description = lib.mdDoc "Client name:client's public DH in base64, for authentication type 1.";
+      description = lib.mdDoc "Client name:client's public DH in base64.";
       default = null;
     };
     i2cp.leaseSetClient.psk.nnn = mkOption {
       type = with types; nullOr str;
-      description = lib.mdDoc "Client name:client's PSK in base64, for authentication type 2.";
+      description = lib.mdDoc "Client name:client's PSK in base64.";
       default = null;
     };
     destination = mkOption {
@@ -260,18 +289,22 @@ let
             optionalNullInt "outbound.lengthVariance" tun.outbound.lengthVariance else [])
         ++ (if tun ? crypto.tagsToSend then
             optionalNullInt "crypto.tagstosend" tun.crypto.tagsToSend else [])
-        ++ (if tun ? signatureType then
-            optionalNullInt "signaturetype" tun.signatureType else [])
+        ++ (if ! tun ? signatureType then [] else
+              if tun.signatureType == null then [] else
+                optionalNullInt "signaturetype" typeMaps.signatureType.${tun.signatureType})
         ++ (if tun ? explicitPeers then
             optionalNullString "explicitPeers" tun.explicitPeers else [])
-        ++ (if tun ? i2cp.leaseSetType then
-            optionalNullInt "i2cp.leaseSetType" tun.i2cp.leaseSetType else [])
-        ++ (if tun ? i2cp.leaseSetEncType then
-            optionalNullString "i2cp.leaseSetEncType" tun.i2cp.leaseSetEncType else [])
+        ++ (if ! tun ? i2cp.leaseSetType then [] else
+              if tun.i2cp.leaseSetType == null then [] else
+                optionalNullInt "i2cp.leaseSetType" typeMaps.i2cp.leaseSetType.${tun.i2cp.leaseSetType})
+        ++ (if ! tun ? i2cp.leaseSetEncType then [] else
+              if tun.i2cp.leaseSetEncType == null then [] else
+                optionalNullString "i2cp.leaseSetEncType" (concatStringsSep "," (map (k: toString typeMaps.i2cp.leaseSetEncType.${k}) tun.i2cp.leaseSetEncType)))
         ++ (if tun ? i2cp.leaseSetPrivKey then
             optionalNullString "i2cp.leaseSetPrivKey" tun.i2cp.leaseSetPrivKey else [])
-        ++ (if tun ? i2cp.leaseSetAuthType then
-            optionalNullInt "i2cp.leaseSetAuthType" tun.i2cp.leaseSetAuthType else [])
+        ++ (if ! tun ? i2cp.leaseSetAuthType then [] else
+              if tun.i2cp.leaseSetAuthType == null then [] else
+                optionalNullInt "i2cp.leaseSetAuthType" typeMaps.i2cp.leaseSetAuthType.${tun.i2cp.leaseSetAuthType})
         ++ (if tun ? i2cp.leaseSetClient.dh.nnn then
             optionalNullString "i2cp.leaseSetClient.dh.nnn" tun.i2cp.leaseSetClient.dh.nnn else [])
         ++ (if tun ? i2cp.leaseSetClient.psk.nnn then
@@ -706,7 +739,7 @@ in
                 description = lib.mdDoc "Connect to particular port at destination.";
               };
               keepaliveInterval = mkOption {
-                type = with types; nullOr int;
+                type = with types; nullOr ints.unsigned;
                 description = lib.mdDoc "Send ping to the destination after this interval in seconds.";
                 default = null;
               };
@@ -749,7 +782,7 @@ in
 
       gracefulShutdown = mkEnableOption (lib.mdDoc ''
         If true, i2pd will be wait for closing transit connections.
-        Enabling this option may delay system shutdown/reboot up to 10 minutes!
+        Enabling this option **may delay system shutdown/reboot/rebuild-switch up to 10 minutes!**
       '');
 
       autoRestart = mkEnableOption (lib.mdDoc ''
@@ -818,3 +851,4 @@ in
     };
   };
 }
+
