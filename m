From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] formats: expose elixirConf.valueType
Date: Thu, 29 Dec 2022 12:44:59 +0000
Message-ID: <208227.patch.950c48c0b032@nixpkgs.nixlore.dev>
In-Reply-To: <208227@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227/commits/950c48c0b032916c995e7e18669051a6a5466857
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/akkoma.nix | 15 ++++-------
 pkgs/pkgs-lib/formats.nix                  | 30 +++++++++++-----------
 2 files changed, 20 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index a5a9f3680b6f..8cd1af2361e3 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -39,11 +39,6 @@ let
     inherit (str) merge;
   };
 
-  elixirValue = with types; recursive (t:
-    nullOr (oneOf [ bool int float str (attrsOf t) (listOf t) ])) // {
-      description = "Elixir value";
-    };
-
   frontend = {
     options = {
       package = mkOption {
@@ -633,7 +628,7 @@ in {
               };
 
               "Pleroma.Repo" = mkOption {
-                type = elixirValue;
+                type = format.valueType;
                 default = {
                   adapter = format.lib.mkRaw "Ecto.Adapters.Postgres";
                   socket_dir = "/run/postgresql";
@@ -761,7 +756,7 @@ in {
               };
 
               ":frontends" = mkOption {
-                type = elixirValue;
+                type = format.valueType;
                 default = mapAttrs
                   (key: val: format.lib.mkMap { name = val.name; ref = val.ref; })
                   cfg.frontends;
@@ -791,7 +786,7 @@ in {
                 ```
               '';
               type = types.submodule {
-                freeformType = elixirValue;
+                freeformType = format.valueType;
                 options = {
                   ":vapid_details" = {
                     subject = mkOption {
@@ -843,7 +838,7 @@ in {
 
             ":logger" = {
               ":backends" = mkOption {
-                type = types.listOf elixirValue;
+                type = types.listOf format.valueType;
                 visible = false;
                 default = with format.lib; [
                   (mkTuple [ (mkRaw "ExSyslogger") (mkAtom ":ex_syslogger") ])
@@ -875,7 +870,7 @@ in {
 
             ":tzdata" = {
               ":data_dir" = mkOption {
-                type = elixirValue;
+                type = format.valueType;
                 internal = true;
                 default = format.lib.mkRaw ''
                   Path.join(System.fetch_env!("CACHE_DIRECTORY"), "tzdata")
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 80260c0e728b..6e8f3c228517 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -310,23 +310,23 @@ rec {
 
           ${concatStringsSep "\n" rootConfigs}
         '';
+
+      valueType = with lib.types; recursive (t: nullOr
+        (oneOf [
+          bool
+          int
+          float
+          str
+          (attrsOf t)
+          (listOf t)
+        ])) // {
+          description = "Elixir value";
+          descriptionClass = "noun";
+        };
     in
     {
-      type = with lib.types; let
-        valueType = recursive (t: nullOr
-          (oneOf [
-            bool
-            int
-            float
-            str
-            (attrsOf t)
-            (listOf t)
-          ])) // {
-            description = "Elixir value";
-            descriptionClass = "noun";
-          };
-      in
-      attrsOf (attrsOf (valueType));
+      inherit valueType;
+      type = with lib.types; attrsOf (attrsOf (valueType));
 
       lib =
         let
