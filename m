From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/hbase: add examples for options
Date: Sat, 11 Feb 2023 14:24:25 +0000
Message-ID: <215835.patch.653d1f053463@nixpkgs.nixlore.dev>
In-Reply-To: <215835@nixpkgs.nixlore.dev>
References: <215835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215835/commits/653d1f053463b85525e02afb7ee91b4b26d966e1
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/hadoop/hbase.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
index 51f11817bacf..a39da2a84eca 100644
--- a/nixos/modules/services/cluster/hadoop/hbase.nix
+++ b/nixos/modules/services/cluster/hadoop/hbase.nix
@@ -24,12 +24,18 @@ let
     extraFlags = mkOption {
       type = with types; listOf str;
       default = [];
+      example = literalExpression ''[ "--backup" ]'';
       description = mdDoc "Extra flags for the ${name} service.";
     };
 
     environment = mkOption {
       type = with types; attrsOf str;
       default = {};
+      example = literalExpression ''
+        {
+          HBASE_MASTER_OPTS = "-Dcom.sun.management.jmxremote.ssl=true";
+        }
+      '';
       description = mdDoc "Environment variables passed to ${name}.";
     };
   } // extraOpts;
@@ -107,6 +113,10 @@ in
       default = {};
       type = with types; attrsOf anything;
       example = literalExpression ''
+        {
+          "hbase.hregion.max.filesize" = 20*1024*1024*1024;
+          "hbase.table.normalization.enabled" = "true";
+        }
       '';
       description = mdDoc ''
         Additional options and overrides for hbase-site.xml
