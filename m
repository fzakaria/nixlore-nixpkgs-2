From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] security.pam.services: allow exclusion of default configuration
Date: Sun, 29 Nov 2020 05:06:01 +0000
Message-ID: <105319.patch.7fae1e490ea9@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/7fae1e490ea907acfc00d20dc37841cdada00d56
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/lib/utils.nix                    | 14 +++++++------
 nixos/modules/security/pam/default.nix | 29 +++++++++++++++++++-------
 2 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 3425e8090210..f4819c2546df 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -145,6 +145,8 @@ rec {
     '';
 
   pam = rec {
+    entryTypes = [ "account" "auth" "password" "session" ];
+
     returnCode = types.enum [
       "success" "open_err" "symbol_err" "service_err" "system_err" "buf_err"
       "perm_denied" "auth_err" "cred_insufficient" "authinfo_unavail"
@@ -163,6 +165,8 @@ rec {
 
     anyEnable = pamCfg: name: any (attrByPath [ "modules" name "enable" ] false) (attrValues pamCfg.services);
 
+    isTypeEnabled = svcCfg: type: all (t: t != type) svcCfg.excludeDefaults;
+
     # See nixos/modules/security/pam/modules/motd.nix for a simple example
     # See nixos/modules/security/pam/modules/unix.nix for a more complex one
     mkPamModule =
@@ -188,12 +192,10 @@ rec {
                 };
 
                 config = mkIf (mkSvcConfigCondition config) {
-                  # TODO: remove those mkDefaults and replace them with the
-                  # include/exclude logic
-                  account = mkDefault (mkAccountConfig config);
-                  auth = mkDefault (mkAuthConfig config);
-                  password = mkDefault (mkPasswordConfig config);
-                  session = mkDefault (mkSessionConfig config);
+                  account = mkIf (isTypeEnabled config "account") (mkAccountConfig config);
+                  auth = mkIf (isTypeEnabled config "auth") (mkAuthConfig config);
+                  password = mkIf (isTypeEnabled config "password") (mkPasswordConfig config);
+                  session = mkIf (isTypeEnabled config "session") (mkSessionConfig config);
                 };
               })
             ];
diff --git a/nixos/modules/security/pam/default.nix b/nixos/modules/security/pam/default.nix
index dc29642ba2e2..d32e7cffcdd2 100644
--- a/nixos/modules/security/pam/default.nix
+++ b/nixos/modules/security/pam/default.nix
@@ -11,7 +11,7 @@ let
   pamEntryModule = entryType: { config, ... }: {
     options = {
       entryType = mkOption {
-        type = types.enum [ "account" "auth" "password" "session" ];
+        type = types.enum utils.pam.entryTypes;
         default = entryType;
         internal = true;
         description = ''
@@ -71,6 +71,7 @@ let
 
   mkEntriesOption = entryType: mkOption {
     type = entriesType entryType;
+    default = {};
     description = ''
       The ${moduleType}-type entries of this service.
     '';
@@ -79,6 +80,17 @@ let
 
   pamServiceModule = { config, ... }: {
     options = {
+      excludeDefaults = mkOption {
+        type = with types; listOf (enum utils.pam.entryTypes);
+        default = [ ];
+        example = utils.pam.entryTypes;
+        description = ''
+          By default, all enabled PAM modules add their configuration under
+          security.pam.services.<name>.{account,auth,password,session}. This
+          option allows to opt out of this by type of entries. The provided
+          example will get you a service with none of the defaults.
+        '';
+      };
 
       account = mkEntriesOption "account";
       auth = mkEntriesOption "auth";
@@ -148,20 +160,21 @@ in
             warn = {
               control = "required";
               path = "pam_warn.so";
-              order = 1;
+              order = 1000;
             };
             deny = {
               control = "required";
               path = "pam_warn.so";
-              order = 2;
+              order = 2000;
             };
           };
         in
-        { # TODO: find out what happens if we remove these mkForce
-          auth = mkForce otherEntries;
-          account = mkForce otherEntries;
-          password = mkForce otherEntries;
-          session = mkForce otherEntries;
+        {
+          excludeDefaults = utils.pam.entryTypes;
+          auth = otherEntries;
+          account = otherEntries;
+          password = otherEntries;
+          session = otherEntries;
         };
 
       # Most of these should be moved to specific modules.
