From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dendrite: Remove non-essential settings
Date: Mon, 10 Oct 2022 15:08:51 +0000
Message-ID: <195376.patch.8bd4077f8d82@nixpkgs.nixlore.dev>
In-Reply-To: <195376@nixpkgs.nixlore.dev>
References: <195376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195376/commits/8bd4077f8d8258521f7ebfe0bd9b5a91c12de62c
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/dendrite.nix | 52 +++-------------------
 1 file changed, 6 insertions(+), 46 deletions(-)

diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
index 27a350cc6aa6..6c5b9e4cd47a 100644
--- a/nixos/modules/services/matrix/dendrite.nix
+++ b/nixos/modules/services/matrix/dendrite.nix
@@ -113,16 +113,6 @@ in
               ```
             '';
           };
-          trusted_third_party_id_servers = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            example = [ "matrix.org" ];
-            default = [ "matrix.org" "vector.im" ];
-            description = lib.mdDoc ''
-              Lists of domains that the server will trust as identity
-              servers to verify third party identifiers such as phone
-              numbers and email addresses
-            '';
-          };
           database = {
             connection_string = lib.mkOption {
               type = lib.types.str;
@@ -139,16 +129,6 @@ in
             };
           };
         };
-        options.client_api = {
-          registration_disabled = lib.mkOption {
-            type = lib.types.bool;
-            default = true;
-            description = lib.mdDoc ''
-              Whether to disable user registration to the server
-              without the shared secret.
-            '';
-          };
-        };
         options.federation_api.database = {
           connection_string = lib.mkOption {
             type = lib.types.str;
@@ -214,25 +194,6 @@ in
             '';
           };
         };
-        options.sync_api.search = {
-          enable = lib.mkEnableOption (lib.mdDoc "Dendrite's full-text search engine");
-          index_path = lib.mkOption {
-            type = lib.types.str;
-            default = "${workingDir}/searchindex";
-            description = lib.mdDoc ''
-              The path the search index will be created in.
-            '';
-          };
-          language = lib.mkOption {
-            type = lib.types.str;
-            default = "en";
-            description = lib.mdDoc ''
-              The language most likely to be used on the server - used when indexing, to
-              ensure the returned results match expectations. A full list of possible languages
-              can be found at https://github.com/blevesearch/bleve/tree/master/analysis/lang
-            '';
-          };
-        };
         options.user_api = {
           account_database = {
             connection_string = lib.mkOption {
@@ -267,11 +228,12 @@ in
         for available options with which to populate settings.
       '';
     };
-    openRegistration = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
+    extraFlags = lib.mkOption {
+      default = [ ];
+      example = [ "-really-enable-open-registration" ];
+      type = lib.types.listOf lib.types.str;
       description = lib.mdDoc ''
-        Allow open registration without secondary verification (reCAPTCHA).
+        Extra arguments to use for executing dendrite.
       '';
     };
   };
@@ -349,9 +311,7 @@ in
           "--https-bind-address :${builtins.toString cfg.httpsPort}"
           "--tls-cert ${cfg.tlsCert}"
           "--tls-key ${cfg.tlsKey}"
-        ] ++ lib.optionals cfg.openRegistration [
-          "--really-enable-open-registration"
-        ]);
+        ] ++ cfg.extraFlags);
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Restart = "on-failure";
       };
