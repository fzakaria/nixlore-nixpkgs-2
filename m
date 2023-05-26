From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/below: Explicitely mark descriptions as using Markdown
Date: Fri, 26 May 2023 16:13:29 +0000
Message-ID: <234245.patch.942f0a01fe34@nixpkgs.nixlore.dev>
In-Reply-To: <234245@nixpkgs.nixlore.dev>
References: <234245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234245/commits/942f0a01fe34014763d0a602e2d97b7b92a33e6b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/below.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/monitoring/below.nix b/nixos/modules/services/monitoring/below.nix
index b1f38c7f820a..92ee3882cac8 100644
--- a/nixos/modules/services/monitoring/below.nix
+++ b/nixos/modules/services/monitoring/below.nix
@@ -13,12 +13,13 @@ let
   mkDisableOption = n: mkOption {
     type = types.bool;
     default = true;
-    description = "Whether to enable ${n}.";
+    description = mdDoc "Whether to enable ${n}.";
   };
-  optionalType = ty: x: mkOption ({
+  optionalType = ty: x: mkOption (x // {
+    description = mdDoc x.description;
     type = (types.nullOr ty);
     default = null;
-  } // x);
+  });
   optionalPath = optionalType types.path;
   optionalStr = optionalType types.str;
   optionalInt = optionalType types.int;
@@ -33,13 +34,13 @@ in {
       };
       collect = {
         diskStats = mkDisableOption "dist_stat collection";
-        ioStats   = mkEnableOption "io.stat collection for cgroups";
+        ioStats   = mkEnableOption (mdDoc "io.stat collection for cgroups");
         exitStats = mkDisableOption "eBPF-based exitstats";
       };
-      compression.enable = mkEnableOption "data compression";
+      compression.enable = mkEnableOption (mdDoc "data compression");
       retention = {
         size = optionalInt {
-          description = mdDoc ''
+          description = ''
             Size limit for below's data, in bytes. Data is deleted oldest-first, in 24h 'shards'.
 
             ::: {.note}
@@ -50,7 +51,7 @@ in {
           '';
         };
         time = optionalInt {
-          description = mdDoc ''
+          description = ''
             Retention time, in seconds.
 
             ::: {.note}
