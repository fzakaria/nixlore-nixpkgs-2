From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] [OPS-1102] Allow BK agent concurrency
Date: Wed, 19 Oct 2022 04:32:25 +0000
Message-ID: <196696.patch.f857d8fad0e6@nixpkgs.nixlore.dev>
In-Reply-To: <196696@nixpkgs.nixlore.dev>
References: <196696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196696/commits/f857d8fad0e6600d7e686db120771fdeb203905a
X-GitHub-Login: rvem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildkite-agents.nix                      | 62 ++++++++++++-------
 nixos/tests/buildkite-agents.nix              | 20 +++++-
 2 files changed, 59 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 69bc5065ff1b..5181a67457ce 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -37,6 +37,23 @@ let
         description = lib.mdDoc "Whether to enable this buildkite agent";
       };
 
+      count = mkOption {
+        default = 1;
+        type = types.int;
+        description = "How many instances of this agent to start";
+      };
+
+      extraServiceConfig = mkOption {
+        default = {};
+        type = types.attrs;
+        description = "Attributes recursively merged into each unit's serviceConfig";
+        example = literalExample ''
+          {
+            EnvironmentFile = "/run/secrets/buildkite/environment";
+          }
+        '';
+      };
+
       package = mkOption {
         default = pkgs.buildkite-agent;
         defaultText = literalExpression "pkgs.buildkite-agent";
@@ -216,16 +233,17 @@ in
     "buildkite-agent-${name}" = {};
   });
 
-  config.systemd.services = mapAgents (name: cfg: {
-    "buildkite-agent-${name}" =
-      { description = "Buildkite Agent";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-        path = cfg.runtimePackages ++ [ cfg.package pkgs.coreutils ];
-        environment = config.networking.proxy.envVars // {
-          HOME = cfg.dataDir;
-          NIX_REMOTE = "daemon";
-        };
+  config.systemd.services = mapAgents (name: cfg:
+    mkMerge ((flip map) (range 1 cfg.count) (n: {
+      "buildkite-agent-${name}-${toString n}" =
+        { description = "Buildkite Agent";
+          wantedBy = [ "multi-user.target" ];
+          after = [ "network.target" ];
+          path = cfg.runtimePackages ++ [ cfg.package pkgs.coreutils ];
+          environment = config.networking.proxy.envVars // {
+            HOME = cfg.dataDir;
+            NIX_REMOTE = "daemon";
+          };
 
         ## NB: maximum care is taken so that secrets (ssh keys and the CI token)
         ##     don't end up in the Nix store.
@@ -253,18 +271,18 @@ in
             EOF
           '';
 
-        serviceConfig =
-          { ExecStart = "${cfg.package}/bin/buildkite-agent start --config ${cfg.dataDir}/buildkite-agent.cfg";
-            User = "buildkite-agent-${name}";
-            RestartSec = 5;
-            Restart = "on-failure";
-            TimeoutSec = 10;
-            # set a long timeout to give buildkite-agent a chance to finish current builds
-            TimeoutStopSec = "2 min";
-            KillMode = "mixed";
-          };
-      };
-  });
+          serviceConfig =
+            { ExecStart = "${cfg.package}/bin/buildkite-agent start --config ${cfg.dataDir}/buildkite-agent.cfg";
+              User = "buildkite-agent-${name}";
+              RestartSec = 5;
+              Restart = "on-failure";
+              TimeoutSec = 10;
+              # set a long timeout to give buildkite-agent a chance to finish current builds
+              TimeoutStopSec = "2 min";
+              KillMode = "mixed";
+            } // cfg.extraServiceConfig;
+        };
+    })));
 
   config.assertions = mapAgents (name: cfg: [
       { assertion = cfg.hooksPath == (hooksDir cfg) || all (v: v == null) (attrValues cfg.hooks);
diff --git a/nixos/tests/buildkite-agents.nix b/nixos/tests/buildkite-agents.nix
index 2c5593323e87..28f3a702210a 100644
--- a/nixos/tests/buildkite-agents.nix
+++ b/nixos/tests/buildkite-agents.nix
@@ -1,6 +1,8 @@
 import ./make-test-python.nix ({ pkgs, ... }:
 
-{
+let
+  envFile = pkgs.writeText "environment" "FOO=bar";
+in {
   name = "buildkite-agent";
   meta = with pkgs.lib.maintainers; {
     maintainers = [ flokli ];
@@ -15,6 +17,11 @@ import ./make-test-python.nix ({ pkgs, ... }:
       two = {
         tokenPath = (pkgs.writeText "my-token" "1234");
       };
+      concurrent = {
+        tokenPath = (pkgs.writeText "my-token" "9123");
+        extraServiceConfig.EnvironmentFile = "${envFile}";
+        count = 8;
+      };
     };
   };
 
@@ -27,5 +34,16 @@ import ./make-test-python.nix ({ pkgs, ... }:
     machine.wait_for_file("/var/lib/buildkite-agent-one/.ssh/id_rsa")
 
     machine.wait_for_file("/var/lib/buildkite-agent-two/buildkite-agent.cfg")
+
+    machine.wait_for_file("/var/lib/buildkite-agent-concurrent/buildkite-agent.cfg")
+
+    # Make sure all 8 concurrent agent units exist and have the environment file set
+    for n in range(1, 8):
+        i = machine.get_unit_info("buildkite-agent-concurrent-{}".format(n))
+        assert (
+            "${envFile}"
+            in i["EnvironmentFiles"]
+        )
+        assert i["LoadState"] == "loaded"
   '';
 })
