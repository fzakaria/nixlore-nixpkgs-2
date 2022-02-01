From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] zammad: test passes!
Date: Tue, 01 Feb 2022 12:36:39 +0000
Message-ID: <157693.patch.74dcaf578442@nixpkgs.nixlore.dev>
In-Reply-To: <157693@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693/commits/74dcaf578442bfafba924e5494bef2dc830d0991
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/zammad.nix |  5 +--
 nixos/tests/zammad.nix                        | 33 ++++++++++++++++++-
 .../networking/misc/zammad/default.nix        |  4 +--
 3 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 13516f154361..4279ebe82d15 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -234,8 +234,7 @@ in
       inherit environment;
       serviceConfig = serviceConfig // {
         # loading all the gems takes time
-        TimeoutStartSec = 600;
-        Restart = "no";
+        TimeoutStartSec = 1200;
       };
       after = [
         "network.target"
@@ -270,6 +269,7 @@ in
           cat ${cfg.secretKeyBaseFile}
         } > ./config/secrets.yml
         ''}
+
         if [ `${config.services.postgresql.package}/bin/psql \
                   --host ${cfg.database.host} \
                   ${optionalString
@@ -307,6 +307,7 @@ in
       serviceConfig = serviceConfig // { Type = "forking"; };
       after = [ "zammad-web.service" ];
       requires = [ "zammad-web.service" ];
+      wants = [ "zammad-web.service" ];
       description = "Zammad scheduler";
       wantedBy = [ "multi-user.target" ];
       script = "./script/scheduler.rb start";
diff --git a/nixos/tests/zammad.nix b/nixos/tests/zammad.nix
index 4da503195623..4e466f6e3b9b 100644
--- a/nixos/tests/zammad.nix
+++ b/nixos/tests/zammad.nix
@@ -6,11 +6,39 @@ import ./make-test-python.nix (
 
     meta.maintainers = with lib.maintainers; [ garbas taeer ];
 
-    nodes.machine = {
+    nodes.machine = { config, ... }: {
       services.zammad.enable = true;
       services.zammad.secretKeyBaseFile = pkgs.writeText "secret" ''
         52882ef142066e09ab99ce816ba72522e789505caba224a52d750ec7dc872c2c371b2fd19f16b25dfbdd435a4dd46cb3df9f82eb63fafad715056bdfe25740d6
       '';
+
+      systemd.services.zammad-locale-cheat =
+        let cfg = config.services.zammad; in
+        {
+          serviceConfig = {
+            Type = "simple";
+            Restart = "always";
+
+            User = "zammad";
+            Group = "zammad";
+            PrivateTmp = true;
+            StateDirectory = "zammad";
+            WorkingDirectory = cfg.dataDir;
+          };
+          wantedBy = [ "zammad-web.service" ];
+          description = "Hack in the locale files so zammad doesn't try to access the internet";
+          script = ''
+            mkdir -p ./config/translations
+            VERSION=$(cat ${cfg.package}/VERSION)
+
+            # If these files are not in place, zammad will try to access the internet.
+            # For the test, we only need to supply en-us.
+            echo '[{"locale":"en-us","alias":"en","name":"English (United States)","active":true,"dir":"ltr"}]' \
+              > ./config/locales-$VERSION.yml
+            echo '[{"locale":"en-us","format":"time","source":"date","target":"mm/dd/yyyy","target_initial":"mm/dd/yyyy"},{"locale":"en-us","format":"time","source":"timestamp","target":"mm/dd/yyyy HH:MM","target_initial":"mm/dd/yyyy HH:MM"}]' \
+              > ./config/translations/en-us-$VERSION.yml
+          '';
+        };
     };
 
     testScript = ''
@@ -19,6 +47,9 @@ import ./make-test-python.nix (
       machine.wait_for_unit("zammad-web.service")
       machine.wait_for_unit("zammad-websocket.service")
       machine.wait_for_unit("zammad-scheduler.service")
+      # wait for zammad to fully come up
+      machine.sleep(120)
+
       # without the grep the command does not produce valid utf-8 for some reason
       with subtest("welcome screen loads"):
           machine.succeed(
diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
index 97e760953183..718839184f59 100644
--- a/pkgs/applications/networking/misc/zammad/default.nix
+++ b/pkgs/applications/networking/misc/zammad/default.nix
@@ -116,9 +116,7 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
-    mkdir -p $out/config
-    cp -R ./* $out
-    rm -R $out/tmp/*
+    cp -R . $out
     cp ${databaseConfig} $out/config/database.yml
     cp ${secretsConfig} $out/config/secrets.yml
     sed -i -e "s|info|debug|" $out/config/environments/production.rb
