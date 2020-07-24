From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] Is this right?
Date: Fri, 24 Jul 2020 16:25:53 +0000
Message-ID: <93777.patch.dfa89b0a7f2b@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777/commits/dfa89b0a7f2b6ecfd5251d454984a7d0aa401694
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/matrix-corporal.nix | 105 ++++++++++++++----
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 84 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
index 4642b8129e91..1207b911f032 100644
--- a/nixos/modules/services/misc/matrix-corporal.nix
+++ b/nixos/modules/services/misc/matrix-corporal.nix
@@ -16,35 +16,94 @@ in
     };
 
     settings = lib.mkOption {
-      type = lib.types.attrs;
-      default = {
-        Matrix = {
-          HomeserverApiEndpoint = "localhost:8008";
-          TimeoutMilliseconds = 45000;
+      default = {};
+      type = with lib.types.submodule {
+        options.Matrix.HomeserverDomainName = lib.mkOption {
+          type = lib.types.str;
+          description = ''
+            The base domain name of your Matrix homeserver.
+            This is what user identifiers contain (@user:example.com), and not necessarily the domain name where the Matrix homeserver is hosted (could actually be matrix.example.com)
+          '';
         };
-        Reconciliation = {
-          UserId = "@matrix-corporal:" + cfg.settings.matrix.HomeserverDomainName;
-          RetryIntervalMilliseconds = 30000;
+        options.Matrix.HomeserverAPIEndpoint = lib.mkOption {
+          type = lib.types.str;
+          default = "localhost:8008";
+          description = ''
+            A URI to the Matrix homeserver's API.
+            This would normally be a local address, as it's convenient to run matrix-corporal on the same machine as Matrix Synapse.
+          '';
         };
-        HttpGateway = {
-          ListenAddress = "127.0.0.1:41080";
+        options.Matrix.TimeoutMilliseconds = lib.mkOption {
+          type = lib.types.ints.positive;
+          default = 45000;
+          description = ''
+            how long (in milliseconds) HTTP requests (from matrix-corporal to Matrix Synapse) are allowed to take before being timed out.
+            Since clients often use long-polling for /sync (usually with a 30-second limit), setting this to a value of more than 30000 is recommended.
+          '';
         };
-        HttpApi = {
-          Enabled = true;
-          ListenAddress = "127.0.0.1:41081";
+
+        options.Reconciliation.UserId = lib.mkOption {
+          type = lib.types.str;
+          default = "@matrix-corporal:" + cfg.settings.Matrix.HomeserverDomainName;
+          description = ''
+            A full Matrix user id of the system (needs to have admin privileges), which will be used to perform reconciliation.
+            This user account, with its admin privileges, will be used to find what users are available on the server, what their current state is, etc.
+            This user account will also invite and kick users out of communities and rooms, so you need to make sure this user is joined to, and has the appropriate privileges, in all rooms and communities that you would like to manage.
+          '';
+        };
+        options.Reconciliation.RetryIntervalMilliseconds = lib.mkOption {
+          type = lib.types.ints.positive;
+          default = 30000;
+          description = ''
+            How long (in milliseconds) to wait before retrying reconciliation, in case the previous reconciliation attempt failed (due to Matrix Synapse being down, etc.).
+          '';
+        };
+        options.HttpGateway.ListenAddress = lib.mkOption {
+          type = lib.types.str;
+          default = "127.0.0.1:41080";
+          description = ''
+            The network address to listen on.
+            It's most likely a local one, as there's usually a reverse proxy (like nginx) capturing all traffic first and forwarding it here later on.
+            If you're running this inside a container, use something like 0.0.0.0:41080.
+          '';
+        };
+        options.HttpGateway.TimeoutMilliseconds = lib.mkOption {
+          type = lib.types.addCheck lib.types.int (x: x >= cfg.Matrix.TimeoutMilliseconds);
+          default = {};
+          description = ''
+            How long (in milliseconds) HTTP requests are allowed to take before being timed out.
+            Since clients often use long-polling for /sync (usually with a 30-second limit), setting this to a value of more than 30000 is recommended.
+            For this same reason, making this value larger than Matrix.TimeoutMilliseconds is required.
+          '';
         };
-        PolicyProvider = {
-          Type = "static_file";
-          Path = "/etc/matrix-corporal/policy.json";
+
+        options.HttpApi.Enabled = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = "Whether the HTTP API is enabled or not";
+        };
+        options.HttpApi.ListenAddress = lib.mkOption {
+          type = lib.types.str;
+          default = "127.0.0.1:41081";
+          description = ''
+            The network address to listen on.
+            It's most likely a local one, as there's usually a reverse proxy (like nginx) capturing all traffic first and forwarding it here later on. If you're running this inside a container, use something like 0.0.0.0:41081.
+          '';
         };
-        Misc = {
-          Debug = true;
+
+        options.PolicyProvider = {
+          Type = lib.mkOption {
+            type = lib.types.str;
+            default = "static_file";
+          };
+        }
+
+        options.Misc.Debug = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = "Whether to enable debug mode or not (enable for more verbose logs)";
         };
       };
-      description = ''
-        Configuration for matrix-corporal, see <link xlink:href="https://github.com/devture/matrix-corporal/blob/master/docs/configuration.md"/>
-        for supported values.
-      '';
     };
   };
 
@@ -53,7 +112,7 @@ in
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         DynamicUser = true;
-        ExecStart = "${cfg.package}/bin/matrix-corporal -c ${matrix-corporal-config}}";
+        ExecStart = "${cfg.package}/bin/matrix-corporal -c ${matrix-corporal-config}";
       };
     };
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b0985e78393..1d7348390389 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4848,6 +4848,8 @@ in
 
   matrix-appservice-discord = callPackage ../servers/matrix-appservice-discord { };
 
+  matrix-corporal = callPackage ../servers/matrix-corporal { };
+
   mautrix-telegram = recurseIntoAttrs (callPackage ../servers/mautrix-telegram { });
 
   mautrix-whatsapp = callPackage ../servers/mautrix-whatsapp { };
