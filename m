From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: make serivces with DynamicUser depend on nscd
Date: Sun, 29 Nov 2020 10:53:00 +0000
Message-ID: <105354.patch.799ef56748a4@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354/commits/799ef56748a45c1c6447826c15a3882176b607d3
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise their username does not resolve to their uid
Fixes #105353
---
 nixos/modules/system/boot/systemd.nix | 70 +++++++++++++++------------
 nixos/tests/sslh.nix                  |  5 ++
 2 files changed, 43 insertions(+), 32 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c22264b3e92d..0bcc16e50998 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -215,38 +215,44 @@ let
     in "${out}/bin/${scriptName}";
 
   unitConfig = { config, options, ... }: {
-    config = {
-      unitConfig =
-        optionalAttrs (config.requires != [])
-          { Requires = toString config.requires; }
-        // optionalAttrs (config.wants != [])
-          { Wants = toString config.wants; }
-        // optionalAttrs (config.after != [])
-          { After = toString config.after; }
-        // optionalAttrs (config.before != [])
-          { Before = toString config.before; }
-        // optionalAttrs (config.bindsTo != [])
-          { BindsTo = toString config.bindsTo; }
-        // optionalAttrs (config.partOf != [])
-          { PartOf = toString config.partOf; }
-        // optionalAttrs (config.conflicts != [])
-          { Conflicts = toString config.conflicts; }
-        // optionalAttrs (config.requisite != [])
-          { Requisite = toString config.requisite; }
-        // optionalAttrs (config.restartTriggers != [])
-          { X-Restart-Triggers = toString config.restartTriggers; }
-        // optionalAttrs (config.description != "") {
-          Description = config.description; }
-        // optionalAttrs (config.documentation != []) {
-          Documentation = toString config.documentation; }
-        // optionalAttrs (config.onFailure != []) {
-          OnFailure = toString config.onFailure; }
-        // optionalAttrs (options.startLimitIntervalSec.isDefined) {
-          StartLimitIntervalSec = toString config.startLimitIntervalSec;
-        } // optionalAttrs (options.startLimitBurst.isDefined) {
-          StartLimitBurst = toString config.startLimitBurst;
-        };
-    };
+    config = mkMerge [
+      {
+        unitConfig =
+          optionalAttrs (config.requires != [])
+            { Requires = toString config.requires; }
+          // optionalAttrs (config.wants != [])
+            { Wants = toString config.wants; }
+          // optionalAttrs (config.after != [])
+            { After = toString config.after; }
+          // optionalAttrs (config.before != [])
+            { Before = toString config.before; }
+          // optionalAttrs (config.bindsTo != [])
+            { BindsTo = toString config.bindsTo; }
+          // optionalAttrs (config.partOf != [])
+            { PartOf = toString config.partOf; }
+          // optionalAttrs (config.conflicts != [])
+            { Conflicts = toString config.conflicts; }
+          // optionalAttrs (config.requisite != [])
+            { Requisite = toString config.requisite; }
+          // optionalAttrs (config.restartTriggers != [])
+            { X-Restart-Triggers = toString config.restartTriggers; }
+          // optionalAttrs (config.description != "") {
+            Description = config.description; }
+          // optionalAttrs (config.documentation != []) {
+            Documentation = toString config.documentation; }
+          // optionalAttrs (config.onFailure != []) {
+            OnFailure = toString config.onFailure; }
+          // optionalAttrs (options.startLimitIntervalSec.isDefined) {
+            StartLimitIntervalSec = toString config.startLimitIntervalSec;
+          } // optionalAttrs (options.startLimitBurst.isDefined) {
+            StartLimitBurst = toString config.startLimitBurst;
+          };
+      }
+      (mkIf (config.serviceConfig.DynamicUser or false) {
+        wants = [ "nscd.service" ];
+        after = [ "nscd.service" ];
+      })
+    ];
   };
 
   serviceConfig = { name, config, ... }: {
diff --git a/nixos/tests/sslh.nix b/nixos/tests/sslh.nix
index 17094606e8e6..aeb92e56c9f9 100644
--- a/nixos/tests/sslh.nix
+++ b/nixos/tests/sslh.nix
@@ -65,6 +65,11 @@ import ./make-test-python.nix {
     server.wait_for_open_port(443)
     server.wait_for_open_port(22)
 
+    # check that sslh depends on nscd because it runs as a DynamicUser but
+    # iptables require the username to resolve
+    server.succeed("systemctl show -p Wants sslh.service | grep nscd.service")
+    server.succeed("systemctl show -p After sslh.service | grep nscd.service")
+
     for arg in ["-6", "-4"]:
         client.wait_until_succeeds(f"ping {arg} -c1 server")
 
