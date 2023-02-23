From: "ngerstle" <ngerstle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/webhook: add additional hook configuration options
Date: Thu, 23 Feb 2023 21:32:06 +0000
Message-ID: <217908.patch.67ebcac1107a@nixpkgs.nixlore.dev>
In-Reply-To: <217908@nixpkgs.nixlore.dev>
References: <217908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217908/commits/67ebcac1107a651e426e1a1e03711985b309fdc8
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/webhook.nix | 65 +++++++++++++++++++
 nixos/tests/webhook.nix                       |  1 +
 2 files changed, 66 insertions(+)

diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
index 2a78491941cf..691f2506bdd0 100644
--- a/nixos/modules/services/networking/webhook.nix
+++ b/nixos/modules/services/networking/webhook.nix
@@ -8,6 +8,19 @@ let
 
   hookFormat = pkgs.formats.json {};
 
+  source-name = {
+    options = {
+      name = mkOption {
+        type = types.str;
+        description = mdDoc "Name";
+      };
+      source = mkOption {
+        type = types.str;
+        description = mdDoc "Source";
+      };
+    };
+  };
+
   hookType = types.submodule ({ name, ... }: {
     freeformType = hookFormat.type;
     options = {
@@ -22,6 +35,58 @@ let
         type = types.str;
         description = mdDoc "The command that should be executed when the hook is triggered.";
       };
+      command-working-directory= mkOption {
+        type = types.str;
+        description = mdDoc "The working directory that will be used for the script when it's executed";
+      };
+      success-http-response-code = mkOption {
+        type = (types.ints.between 99 600);
+        default = 200;
+        description = mdDoc "The HTTP status code to be returned upon success";
+      };
+      http-methods = mkOption {
+        type = with types; listOf str;
+        default = [ "POST" "PUT" "GET" ];
+        description = mdDoc "The list of allowed HTTP methods, such as POST and GET";
+      };
+
+      pass-environment-to-command = mkOption {
+        type = with types; listOf (submodule {
+          options = {
+            envname = mkOption {
+              type = types.str;
+              description = mdDoc "Environment variable name";
+            };
+            name = mkOption {
+              type = types.str;
+              description = mdDoc "Name";
+            };
+            source = mkOption {
+              type = types.str;
+              description = mdDoc "Source";
+            };
+          };
+        });
+        default = [];
+        description = mdDoc "The list of arguments that will be passed to the command as environment variables.";
+      };
+
+      pass-arguments-to-command= mkOption {
+        type = with types; listOf (submodule source-name);
+        default = [];
+        description = mdDoc "The list of arguments that will be passed to the command.";
+      };
+
+      parse-parameters-as-json= mkOption {
+        type = with types; listOf (submodule source-name);
+        default = [];
+        description = mdDoc ''
+          The list of arguments that contain JSON strings. These parameters will
+          be decoded by webhook and you can access them like regular objects in
+          rules and pass-arguments-to-command.
+          '';
+      };
+
     };
   });
 
diff --git a/nixos/tests/webhook.nix b/nixos/tests/webhook.nix
index ed7051408640..89691241de72 100644
--- a/nixos/tests/webhook.nix
+++ b/nixos/tests/webhook.nix
@@ -20,6 +20,7 @@ in
           echo = {
             execute-command = "echo";
             response-message = "Webhook is reachable!";
+            success-http-response-code = 200;
           };
         };
         hooksTemplated = {
