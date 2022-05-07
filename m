From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/hadoop.hbase: change mkOption to mkEnableOption
Date: Sat, 07 May 2022 12:38:21 +0000
Message-ID: <171949.patch.45d8675681cb@nixpkgs.nixlore.dev>
In-Reply-To: <171949@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949/commits/45d8675681cb772549f3f3047cb837a285dc6d37
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/hadoop/hbase.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
index 050bcd03749d..246775dc8987 100644
--- a/nixos/modules/services/cluster/hadoop/hbase.nix
+++ b/nixos/modules/services/cluster/hadoop/hbase.nix
@@ -9,11 +9,7 @@ in
 {
   options.services.hadoop = {
 
-    gatewayRole.enableHbaseCli = mkOption {
-      description = "Whether to enable HBase CLI tools";
-      default = false;
-      type = types.bool;
-    };
+    gatewayRole.enableHbaseCli = mkEnableOption "HBase CLI tools";
 
     hbaseSiteDefault = mkOption {
       default = {
