From: "Ryan Lue" <hello@ryanlue.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] romm: run scan and streaming workers
Date: Sun, 13 Dec 2026 14:25:44 +0000
Message-ID: <601874.patch.af6d0874f767@nixpkgs.nixlore.dev>
In-Reply-To: <601874@nixpkgs.nixlore.dev>
References: <601874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601874/commits/af6d0874f767035fdfc9e5d677a66313541610ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit cc4446add2cbf17bde385fd22f71a742e1a5c857)
---
 nixos/modules/services/web-apps/romm.nix | 24 +++++++++++++++++++++++-
 nixos/tests/romm.nix                     | 18 ++++++++++++++++++
 2 files changed, 41 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/romm.nix b/nixos/modules/services/web-apps/romm.nix
index bdb7bee8cad5..5c56c14e3a85 100644
--- a/nixos/modules/services/web-apps/romm.nix
+++ b/nixos/modules/services/web-apps/romm.nix
@@ -40,7 +40,7 @@ let
     DB_PORT = toString cfg.database.port;
     REDIS_HOST = redisHost;
     REDIS_PORT = toString cfg.redis.port;
-    # The rq and rqscheduler CLIs do not read RomM's REDIS_* variables.
+    # The rq CLI does not read RomM's REDIS_* variables.
     RQ_REDIS_HOST = redisHost;
     RQ_REDIS_PORT = toString cfg.redis.port;
     RQ_REDIS_URL = "redis://${redisHost}:${toString cfg.redis.port}/0";
@@ -361,6 +361,28 @@ in
       };
     };
 
+    systemd.services.romm-scan-worker = {
+      description = "RomM RQ scan worker";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "romm.service" ];
+      requires = [ "romm.service" ];
+      environment = commonEnv;
+      serviceConfig = commonServiceConfig // {
+        ExecStart = "${cfg.package}/bin/romm-scan-worker";
+      };
+    };
+
+    systemd.services.romm-streaming-worker = {
+      description = "RomM RQ streaming worker";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "romm.service" ];
+      requires = [ "romm.service" ];
+      environment = commonEnv;
+      serviceConfig = commonServiceConfig // {
+        ExecStart = "${cfg.package}/bin/romm-streaming-worker";
+      };
+    };
+
     systemd.services.romm-scheduler = {
       description = "RomM RQ scheduler";
       wantedBy = [ "multi-user.target" ];
diff --git a/nixos/tests/romm.nix b/nixos/tests/romm.nix
index 697315d719a5..a22bd4756b13 100644
--- a/nixos/tests/romm.nix
+++ b/nixos/tests/romm.nix
@@ -36,10 +36,28 @@
         machine.wait_for_unit("romm.service")
         machine.wait_for_open_port(8080)
         machine.wait_for_unit("romm-worker.service")
+        machine.wait_for_unit("romm-scan-worker.service")
+        machine.wait_for_unit("romm-streaming-worker.service")
         machine.wait_for_unit("romm-scheduler.service")
         machine.wait_for_unit("romm-watcher.service")
         machine.wait_for_unit("nginx.service")
 
+    with subtest("every queue has a live worker"):
+        # RomM refuses to queue a scan unless a worker listens on `scans`.
+        for queue in ["high", "default", "low", "scans", "streaming"]:
+            machine.wait_until_succeeds(
+                "${config.nodes.machine.services.romm.package.pythonEnv}/bin/python -c "
+                "'from redis import Redis; from rq import Queue, Worker; "
+                f"q = Queue(\"{queue}\", connection=Redis()); "
+                "assert any(w.death_date is None for w in Worker.all(queue=q))'",
+                timeout=60,
+            )
+
+    with subtest("RQ processes stay up"):
+        for unit in ["romm-worker", "romm-scan-worker", "romm-streaming-worker", "romm-scheduler"]:
+            restarts = machine.succeed(f"systemctl show -P NRestarts {unit}.service").strip()
+            assert restarts == "0", f"{unit} restarted {restarts} times"
+
     with subtest("backend API answers"):
         heartbeat = json.loads(machine.succeed("curl -sf http://127.0.0.1:8080/api/heartbeat"))
         assert heartbeat["SYSTEM"]["VERSION"] == ${builtins.toJSON config.nodes.machine.services.romm.package.version}
