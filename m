From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] oneOf submodule didnt work, not that I really expected it to
Date: Fri, 24 Jul 2020 16:25:55 +0000
Message-ID: <93777.patch.99eb37799a99@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777/commits/99eb37799a99e49f8d25be81dd344f270521bfb6
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/matrix-corporal.nix | 73 +++++++++++++++++--
 1 file changed, 65 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
index 633f78c10ae8..91e6e3e74cf5 100644
--- a/nixos/modules/services/misc/matrix-corporal.nix
+++ b/nixos/modules/services/misc/matrix-corporal.nix
@@ -17,9 +17,10 @@ in
 
     settings = lib.mkOption {
       default = {};
-      type = with lib.types.submodule {
+      type = lib.types.submodule {
         options.Matrix.HomeserverDomainName = lib.mkOption {
           type = lib.types.str;
+          default = "localhost";
           description = ''
             The base domain name of your Matrix homeserver.
             This is what user identifiers contain (@user:example.com), and not necessarily the domain name where the Matrix homeserver is hosted (could actually be matrix.example.com)
@@ -68,8 +69,8 @@ in
           '';
         };
         options.HttpGateway.TimeoutMilliseconds = lib.mkOption {
-          type = lib.types.addCheck lib.types.int (x: x >= cfg.Matrix.TimeoutMilliseconds);
-          default = {};
+          type = lib.types.addCheck lib.types.int (x: x >= cfg.settings.Matrix.TimeoutMilliseconds);
+          default = cfg.settings.Matrix.TimeoutMilliseconds;
           description = ''
             How long (in milliseconds) HTTP requests are allowed to take before being timed out.
             Since clients often use long-polling for /sync (usually with a 30-second limit), setting this to a value of more than 30000 is recommended.
@@ -82,6 +83,11 @@ in
           default = true;
           description = "Whether the HTTP API is enabled or not";
         };
+        options.HttpApi.TimeoutMilliseconds = lib.mkOption {
+          type = lib.types.int;
+          default = 10000; # Seems good?
+          description = "How long (in milliseconds) HTTP requests are allowed to take before being timed out.";
+        };
         options.HttpApi.ListenAddress = lib.mkOption {
           type = lib.types.str;
           default = "127.0.0.1:41081";
@@ -91,10 +97,61 @@ in
           '';
         };
 
-        options.PolicyProvider = {
-          Type = lib.mkOption {
-            type = lib.types.str;
-            default = "static_file";
+        options.PolicyProvider = lib.mkOption {
+          type = lib.types.oneOf [
+            lib.types.submodule {
+              Type = lib.mkOption {
+                type = lib.types.addCheck lib.types.str (x: x == "static_file");
+                default = "static_file";
+                description = "Type of Policy Provider";
+              };
+              Path = lib.mkOption {
+                type = lib.types.path;
+                default = "/etc/matrix-corporal/policy.json";
+                description = "Path to policy file";
+              };
+            }
+            lib.types.submodule {
+              Type = lib.mkOption {
+                type = lib.types.addCheck lib.types.str (x: x == "http");
+                default = "http";
+                description = "Type of Policy Provider";
+              };
+              Uri = lib.mkOption {
+                type = lib.types.str;
+                description = "The URL from which matrix-corporal will fetch the policy (a GET request is made).";
+              };
+              CachePath = lib.mkOption {
+                type = lib.types.nullOr lib.types.path;
+                default = "/var/matrix-corporal/last-policy.json";
+                description = "A path to a local file, where matrix-corporal will store the last-fetched policy. It's important to store it locally to prevent downtime in case the policy provider is temporarily unavailable for some reason. Can be set to null to disable caching (not recommended).";
+              };
+              ReloadIntervalSeconds = lib.mkOption {
+                type = lib.types.nullOr lib.types.ints.positive;
+                default = 1800;
+                description = "An interval duration at which the policy provider will re-fetch the policy from the given URL. Can be set to 0 or null to disable reloading.";
+              };
+              TimeoutMilliseconds = lib.mkOption {
+                type = lib.types.nullOr lib.types.ints.positive;
+                default = 30000;
+                description = "how long (in milliseconds) HTTP requests (from matrix-corporal to the policy-serving Uri) are allowed to take before being timed out. Can be set to null to allow for unlimited waits (not recommended).";
+              };
+            }
+            lib.types.submodule {
+              Type = lib.mkOption {
+                type = lib.types.addCheck lib.types.str (x: x == "last_seen_store_policy");
+                default = "last_seen_store_policy";
+                description = "Type of Policy Provider";
+              };
+              CachePath = lib.mkOption {
+                type = lib.types.nullOr lib.types.path;
+                default = "/var/matrix-corporal/last-policy.json";
+                description = "A path to a local file, where matrix-corporal will store the last-fetched policy. It's important to store it locally to prevent downtime in case the policy provider is temporarily unavailable for some reason. Can be set to null to disable caching (not recommended).";
+              };
+            }
+          ];
+          default = {
+            Type = "static_file";
           };
         };
 
@@ -111,7 +168,7 @@ in
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         DynamicUser = true;
-        ExecStart = "${cfg.package}/bin/matrix-corporal -c ${matrix-corporal-config}";
+        ExecStart = "${cfg.package}/bin/devture-matrix-corporal -config ${matrix-corporal-config}";
       };
     };
   };
