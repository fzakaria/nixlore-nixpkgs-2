From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/immich: init tests
Date: Sat, 22 Jul 2023 09:47:52 +0000
Message-ID: <244803.patch.531ddadb327c@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803/commits/531ddadb327c0c2a75642acfa7d19b5dcc50a8a7
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/web-apps/immich.nix | 69 +++++++++++++++++++++++++++++++++
 pkgs/servers/immich/default.nix |  1 +
 3 files changed, 71 insertions(+)
 create mode 100644 nixos/tests/web-apps/immich.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5b2e12a501bf..8ffc0ae9414a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -374,6 +374,7 @@ in {
   i3wm = handleTest ./i3wm.nix {};
   icingaweb2 = handleTest ./icingaweb2.nix {};
   iftop = handleTest ./iftop.nix {};
+  immich = handleTest ./web-apps/immich.nix {};
   incron = handleTest ./incron.nix {};
   influxdb = handleTest ./influxdb.nix {};
   influxdb2 = handleTest ./influxdb2.nix {};
diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
new file mode 100644
index 000000000000..572598b212d3
--- /dev/null
+++ b/nixos/tests/web-apps/immich.nix
@@ -0,0 +1,69 @@
+import ../make-test-python.nix ({pkgs, ...}: let
+  typesenseApiKeyFile = pkgs.writeText "typesense-api-key" "12318551487654187654";
+in {
+  name = "immich-nixos";
+  # TODO second machine test distributed setup
+  nodes.machine = {
+    self,
+    pkgs,
+    ...
+  }: {
+    # These tests need a little more juice
+    virtualisation.cores = 2;
+    virtualisation.memorySize = 2048;
+
+    services.immich = {
+      enable = true;
+      server.typesense.apiKeyFile = typesenseApiKeyFile;
+    };
+
+    services.typesense = {
+      enable = true;
+      # In a real setup you should generate an api key for immich
+      # and not use the admin key!
+      apiKeyFile = typesenseApiKeyFile;
+      settings.server.api-address = "127.0.0.1";
+    };
+
+    services.postgresql = {
+      enable = true;
+      identMap = ''
+        # ArbitraryMapName systemUser DBUser
+        superuser_map      root      postgres
+        superuser_map      postgres  postgres
+        # Let other names login as themselves
+        superuser_map      /^(.*)$   \1
+      '';
+      authentication = pkgs.lib.mkOverride 10 ''
+        local sameuser all peer map=superuser_map
+      '';
+
+      ensureDatabases = [ "immich" ];
+      ensureUsers = [
+        {
+          name = "immich";
+          ensurePermissions = {
+            "DATABASE immich" = "ALL PRIVILEGES";
+          };
+        }
+      ];
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    # wait for our service to start
+    machine.wait_for_unit("immich-server.service")
+    # machine.wait_for_open_port(${toString 1234})
+    # machine.succeed("curl --fail http://localhost:${toString 1234}/")
+
+    machine.wait_for_open_port(${toString 3000})
+    machine.wait_for_open_port(${toString 3001})
+    machine.wait_for_open_port(${toString 3002})
+    machine.wait_for_open_port(${toString 3003})
+    # TODO microservices
+    # TODO machine learning
+    # TODO web
+  '';
+})
diff --git a/pkgs/servers/immich/default.nix b/pkgs/servers/immich/default.nix
index 6009b3e4b9f3..3c2b14f4bbbd 100644
--- a/pkgs/servers/immich/default.nix
+++ b/pkgs/servers/immich/default.nix
@@ -273,6 +273,7 @@ buildNpmPackage' {
   '';
 
   passthru = {
+    tests = { inherit (nixosTests) immich; };
     inherit cli web machine-learning;
     updateScript = ./update.sh;
   };
