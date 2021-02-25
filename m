From: "Parthiv Seetharaman" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add dendrite support
Date: Thu, 25 Feb 2021 22:37:05 +0000
Message-ID: <114419.patch.d1c86bb141be@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419/commits/d1c86bb141be507d45b9c7415af784d9a96ca4c2
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/matrix-appservices/as-formats.nix      |  1 -
 .../misc/matrix-appservices/default.nix         | 17 +++++++++++------
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-appservices/as-formats.nix b/nixos/modules/services/misc/matrix-appservices/as-formats.nix
index 86b1930e366f..fa7a4cf3697f 100644
--- a/nixos/modules/services/misc/matrix-appservices/as-formats.nix
+++ b/nixos/modules/services/misc/matrix-appservices/as-formats.nix
@@ -81,7 +81,6 @@ in
         id = "${botName}-puppet";
         sender_localpart = "_${botName}puppet_bot";
         protocols = [ ];
-        "de.sorunome.msc2409.push_ephemeral" = true;
         namespaces = {
           rooms = [ ];
           users = [
diff --git a/nixos/modules/services/misc/matrix-appservices/default.nix b/nixos/modules/services/misc/matrix-appservices/default.nix
index 56f8f96c943c..181ef49bf27c 100644
--- a/nixos/modules/services/misc/matrix-appservices/default.nix
+++ b/nixos/modules/services/misc/matrix-appservices/default.nix
@@ -106,7 +106,7 @@ in
       };
 
       homeserver = mkOption {
-        type = types.enum [ "matrix-synapse" null ];
+        type = types.enum [ "matrix-synapse" "dendrite" null ];
         default = "matrix-synapse";
         description = ''
           The homeserver software the appservices connect to. This will ensure appservices
@@ -161,13 +161,18 @@ in
     systemd.services = (mapAttrs' (n: v: nameValuePair "matrix-as-${n}" (mkService n v)) cfg.services) // {
       # Add the matrix service to the groups of all appservices to give access to the registration file
       matrix-synapse.serviceConfig.SupplementaryGroups = mapAttrsToList (n: v: "matrix-as-${n}") cfg.services;
+      dendrite.serviceConfig.SupplementaryGroups = mapAttrsToList (n: v: "matrix-as-${n}") cfg.services;
     };
 
-    services = mkIf cfg.addRegistrationFiles {
-      matrix-synapse.app_service_config_files = mkIf (cfg.homeserver == "matrix-synapse")
-        (mapAttrsToList (n: _: "/var/lib/matrix-as-${n}/${n}-registration.yaml")
-          (filterAttrs (_: v: v.registrationData != { }) cfg.services));
-    };
+    services =
+      let
+        registrationFiles = mapAttrsToList (n: _: "/var/lib/matrix-as-${n}/${n}-registration.yaml")
+            (filterAttrs (_: v: v.registrationData != { }) cfg.services);
+      in
+      mkIf cfg.addRegistrationFiles {
+        matrix-synapse.app_service_config_files = mkIf (cfg.homeserver == "matrix-synapse") registrationFiles;
+        dendrite.settings.app_service_api.config_files = mkIf (cfg.homeserver == "dendrite") registrationFiles;
+      };
   };
 
   meta.maintainers = with maintainers; [ pacman99 Flakebi ];
