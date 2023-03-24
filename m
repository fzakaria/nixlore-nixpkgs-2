From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prosody module: add mod_pubsub
Date: Fri, 24 Mar 2023 17:00:01 +0000
Message-ID: <222916.patch.7d5fbbcf0ae4@nixpkgs.nixlore.dev>
In-Reply-To: <222916@nixpkgs.nixlore.dev>
References: <222916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222916/commits/7d5fbbcf0ae4e5b9abcb848936b107994867665c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 9f68853f9fa8..000e77ccddec 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -390,6 +390,54 @@ let
     };
   };
 
+  pubsubOpts = { ... }: {
+    options = {
+      domain = mkOption {
+        type = types.nullOr types.str;
+        description = lib.mdDoc "Domain name for the pubsub service.";
+      };
+
+      # https://prosody.im/doc/modules/mod_pubsub
+      admins = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [ "admin1@example.com" "admin2@example.com" ];
+        description = lib.mdDoc "List of administrators of the current pubsub host.";
+      };
+      defaultAdminAffiliation = mkOption {
+        type = types.str;
+        default = "owner";
+        description = lib.mdDoc "The default affiliation of admins to nodes.";
+      };
+      autocreateOnSubscribe = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc "Whether to automatically create non-existent nodes when someone subscribes.";
+      };
+      autocreateOnPublish = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc "Whether to automatically create non-existent nodes when someone publishes.";
+      };
+      maxItems = mkOption {
+        type = types.int;
+        default = 256;
+        description = lib.mdDoc "Limit on how many items nodes can be configured to store.";
+      };
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = lib.mdDoc "Additional virtual host specific configuration.";
+        example = ''
+          expose_publisher = true
+          pubsub_summary_templates = {
+              ["http://www.w3.org/2005/Atom"] = "{summary|or{{author/name|and{{author/name} posted }}{title}}}";
+          }
+        '';
+      };
+    };
+  };
+
   uploadHttpOpts = { ... }: {
     options = {
       domain = mkOption {
@@ -672,6 +720,16 @@ in
         description = lib.mdDoc "Multi User Chat (MUC) configuration";
       };
 
+      pubsub = mkOption {
+        description = lib.mdDoc "Configures pubsub service";
+        type = types.nullOr (types.submodule pubsubOpts);
+        default = null;
+        example = {
+          domain = "pubsub.my-xmpp-example-host.org";
+          maxItems = 10000;
+        };
+      };
+
       virtualHosts = mkOption {
 
         description = lib.mdDoc "Define the virtual hosts";
@@ -788,6 +846,7 @@ in
         ${ lib.concatStringsSep "\n  " (lib.mapAttrsToList
           (name: val: optionalString val "${toLua name};")
         cfg.modules) }
+        ${lib.optionalString (cfg.pubsub != null) "\"pubsub\";"}
         ${ lib.concatStringsSep "\n" (map (x: "${toLua x};") cfg.package.communityModules)}
         ${ lib.concatStringsSep "\n" (map (x: "${toLua x};") cfg.extraModules)}
       };
@@ -840,6 +899,16 @@ in
             ${ muc.extraConfig }
         '') cfg.muc}
 
+      ${lib.optionalString (cfg.pubsub != null) ''
+        Component "${cfg.pubsub.domain}" "pubsub"
+            admins = ${toLua cfg.pubsub.admins}
+            default_admin_affiliation = ${toLua cfg.pubsub.defaultAdminAffiliation}
+            autocreate_on_subscribe = ${toLua cfg.pubsub.autocreateOnSubscribe}
+            autocreate_on_publish = ${toLua cfg.pubsub.autocreateOnPublish}
+            pubsub_max_items = ${toLua cfg.pubsub.maxItems}
+            ${cfg.pubsub.extraConfig}
+      ''}
+
       ${ lib.optionalString (cfg.uploadHttp != null) ''
         -- TODO: think about migrating this to mod-http_file_share instead.
         Component ${toLua cfg.uploadHttp.domain} "http_upload"
