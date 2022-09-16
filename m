From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/tests/peertube: add test for plugins
Date: Fri, 16 Sep 2022 13:50:19 +0000
Message-ID: <191497.patch.47fc3aac4dcc@nixpkgs.nixlore.dev>
In-Reply-To: <191497@nixpkgs.nixlore.dev>
References: <191497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191497/commits/47fc3aac4dccc79244c71a919a9fec57105c300e
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: a-kenji <aks.kenji@protonmail.com>
---
 nixos/tests/all-tests.nix                 |   2 +-
 nixos/tests/web-apps/peertube.nix         | 132 ----------------------
 nixos/tests/web-apps/peertube/base.nix    | 132 ++++++++++++++++++++++
 nixos/tests/web-apps/peertube/default.nix |   7 ++
 nixos/tests/web-apps/peertube/plugins.nix |  85 ++++++++++++++
 pkgs/servers/peertube/default.nix         |   2 +-
 6 files changed, 226 insertions(+), 134 deletions(-)
 delete mode 100644 nixos/tests/web-apps/peertube.nix
 create mode 100644 nixos/tests/web-apps/peertube/base.nix
 create mode 100644 nixos/tests/web-apps/peertube/default.nix
 create mode 100644 nixos/tests/web-apps/peertube/plugins.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9479c15918f0..d520b9a5ca62 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -433,7 +433,7 @@ in {
   parsedmarc = handleTest ./parsedmarc {};
   pdns-recursor = handleTest ./pdns-recursor.nix {};
   peerflix = handleTest ./peerflix.nix {};
-  peertube = handleTestOn ["x86_64-linux"] ./web-apps/peertube.nix {};
+  peertube = handleTestOn ["x86_64-linux"] ./web-apps/peertube {};
   pgadmin4 = handleTest ./pgadmin4.nix {};
   pgadmin4-standalone = handleTest ./pgadmin4-standalone.nix {};
   pgjwt = handleTest ./pgjwt.nix {};
diff --git a/nixos/tests/web-apps/peertube.nix b/nixos/tests/web-apps/peertube.nix
deleted file mode 100644
index ecc45bff2e2c..000000000000
--- a/nixos/tests/web-apps/peertube.nix
+++ /dev/null
@@ -1,132 +0,0 @@
-import ../make-test-python.nix ({pkgs, ...}:
-{
-  name = "peertube";
-  meta.maintainers = with pkgs.lib.maintainers; [ izorkin ];
-
-  nodes = {
-    database = {
-      networking = {
-       interfaces.eth1 = {
-          ipv4.addresses = [
-            { address = "192.168.2.10"; prefixLength = 24; }
-          ];
-        };
-        firewall.allowedTCPPorts = [ 5432 31638 ];
-      };
-
-      services.postgresql = {
-        enable = true;
-        enableTCPIP = true;
-        authentication = ''
-          hostnossl peertube_local peertube_test 192.168.2.11/32 md5
-        '';
-        initialScript = pkgs.writeText "postgresql_init.sql" ''
-          CREATE ROLE peertube_test LOGIN PASSWORD '0gUN0C1mgST6czvjZ8T9';
-          CREATE DATABASE peertube_local TEMPLATE template0 ENCODING UTF8;
-          GRANT ALL PRIVILEGES ON DATABASE peertube_local TO peertube_test;
-          \connect peertube_local
-          CREATE EXTENSION IF NOT EXISTS pg_trgm;
-          CREATE EXTENSION IF NOT EXISTS unaccent;
-        '';
-      };
-
-      services.redis.servers.peertube = {
-        enable = true;
-        bind = "0.0.0.0";
-        requirePass = "turrQfaQwnanGbcsdhxy";
-        port = 31638;
-      };
-    };
-
-    server = { pkgs, ... }: {
-      environment = {
-        etc = {
-          "peertube/password-posgressql-db".text = ''
-            0gUN0C1mgST6czvjZ8T9
-          '';
-          "peertube/password-redis-db".text = ''
-            turrQfaQwnanGbcsdhxy
-          '';
-        };
-      };
-
-      networking = {
-        interfaces.eth1 = {
-          ipv4.addresses = [
-            { address = "192.168.2.11"; prefixLength = 24; }
-          ];
-        };
-        extraHosts = ''
-          192.168.2.11 peertube.local
-        '';
-        firewall.allowedTCPPorts = [ 9000 ];
-      };
-
-      services.peertube = {
-        enable = true;
-        localDomain = "peertube.local";
-        enableWebHttps = false;
-
-        database = {
-          host = "192.168.2.10";
-          name = "peertube_local";
-          user = "peertube_test";
-          passwordFile = "/etc/peertube/password-posgressql-db";
-        };
-
-        redis = {
-          host = "192.168.2.10";
-          port = 31638;
-          passwordFile = "/etc/peertube/password-redis-db";
-        };
-
-        settings = {
-          listen = {
-            hostname = "0.0.0.0";
-          };
-          instance = {
-            name = "PeerTube Test Server";
-          };
-        };
-      };
-    };
-
-    client = {
-      environment.systemPackages = [ pkgs.jq ];
-      networking = {
-       interfaces.eth1 = {
-          ipv4.addresses = [
-            { address = "192.168.2.12"; prefixLength = 24; }
-          ];
-        };
-        extraHosts = ''
-          192.168.2.11 peertube.local
-        '';
-      };
-    };
-
-  };
-
-  testScript = ''
-    start_all()
-
-    database.wait_for_unit("postgresql.service")
-    database.wait_for_unit("redis-peertube.service")
-
-    database.wait_for_open_port(5432)
-    database.wait_for_open_port(31638)
-
-    server.wait_for_unit("peertube.service")
-    server.wait_for_open_port(9000)
-
-    # Check if PeerTube is running
-    client.succeed("curl --fail http://peertube.local:9000/api/v1/config/about | jq -r '.instance.name' | grep 'PeerTube\ Test\ Server'")
-
-    # Check PeerTube CLI version
-    assert "${pkgs.peertube.version}" in server.succeed('su - peertube -s /bin/sh -c "peertube --version"')
-
-    client.shutdown()
-    server.shutdown()
-    database.shutdown()
-  '';
-})
diff --git a/nixos/tests/web-apps/peertube/base.nix b/nixos/tests/web-apps/peertube/base.nix
new file mode 100644
index 000000000000..869643bb07f5
--- /dev/null
+++ b/nixos/tests/web-apps/peertube/base.nix
@@ -0,0 +1,132 @@
+import ../../make-test-python.nix ({pkgs, ...}:
+{
+  name = "peertube";
+  meta.maintainers = with pkgs.lib.maintainers; [ izorkin ];
+
+  nodes = {
+    database = {
+      networking = {
+       interfaces.eth1 = {
+          ipv4.addresses = [
+            { address = "192.168.2.10"; prefixLength = 24; }
+          ];
+        };
+        firewall.allowedTCPPorts = [ 5432 31638 ];
+      };
+
+      services.postgresql = {
+        enable = true;
+        enableTCPIP = true;
+        authentication = ''
+          hostnossl peertube_local peertube_test 192.168.2.11/32 md5
+        '';
+        initialScript = pkgs.writeText "postgresql_init.sql" ''
+          CREATE ROLE peertube_test LOGIN PASSWORD '0gUN0C1mgST6czvjZ8T9';
+          CREATE DATABASE peertube_local TEMPLATE template0 ENCODING UTF8;
+          GRANT ALL PRIVILEGES ON DATABASE peertube_local TO peertube_test;
+          \connect peertube_local
+          CREATE EXTENSION IF NOT EXISTS pg_trgm;
+          CREATE EXTENSION IF NOT EXISTS unaccent;
+        '';
+      };
+
+      services.redis.servers.peertube = {
+        enable = true;
+        bind = "0.0.0.0";
+        requirePass = "turrQfaQwnanGbcsdhxy";
+        port = 31638;
+      };
+    };
+
+    server = { pkgs, ... }: {
+      environment = {
+        etc = {
+          "peertube/password-posgressql-db".text = ''
+            0gUN0C1mgST6czvjZ8T9
+          '';
+          "peertube/password-redis-db".text = ''
+            turrQfaQwnanGbcsdhxy
+          '';
+        };
+      };
+
+      networking = {
+        interfaces.eth1 = {
+          ipv4.addresses = [
+            { address = "192.168.2.11"; prefixLength = 24; }
+          ];
+        };
+        extraHosts = ''
+          192.168.2.11 peertube.local
+        '';
+        firewall.allowedTCPPorts = [ 9000 ];
+      };
+
+      services.peertube = {
+        enable = true;
+        localDomain = "peertube.local";
+        enableWebHttps = false;
+
+        database = {
+          host = "192.168.2.10";
+          name = "peertube_local";
+          user = "peertube_test";
+          passwordFile = "/etc/peertube/password-posgressql-db";
+        };
+
+        redis = {
+          host = "192.168.2.10";
+          port = 31638;
+          passwordFile = "/etc/peertube/password-redis-db";
+        };
+
+        settings = {
+          listen = {
+            hostname = "0.0.0.0";
+          };
+          instance = {
+            name = "PeerTube Test Server";
+          };
+        };
+      };
+    };
+
+    client = {
+      environment.systemPackages = [ pkgs.jq ];
+      networking = {
+       interfaces.eth1 = {
+          ipv4.addresses = [
+            { address = "192.168.2.12"; prefixLength = 24; }
+          ];
+        };
+        extraHosts = ''
+          192.168.2.11 peertube.local
+        '';
+      };
+    };
+
+  };
+
+  testScript = ''
+    start_all()
+
+    database.wait_for_unit("postgresql.service")
+    database.wait_for_unit("redis-peertube.service")
+
+    database.wait_for_open_port(5432)
+    database.wait_for_open_port(31638)
+
+    server.wait_for_unit("peertube.service")
+    server.wait_for_open_port(9000)
+
+    # Check if PeerTube is running
+    client.succeed("curl --fail http://peertube.local:9000/api/v1/config/about | jq -r '.instance.name' | grep 'PeerTube\ Test\ Server'")
+
+    # Check PeerTube CLI version
+    assert "${pkgs.peertube.version}" in server.succeed('su - peertube -s /bin/sh -c "peertube --version"')
+
+    client.shutdown()
+    server.shutdown()
+    database.shutdown()
+  '';
+})
diff --git a/nixos/tests/web-apps/peertube/default.nix b/nixos/tests/web-apps/peertube/default.nix
new file mode 100644
index 000000000000..8bb6afc9e91e
--- /dev/null
+++ b/nixos/tests/web-apps/peertube/default.nix
@@ -0,0 +1,7 @@
+{ system ? builtins.currentSystem
+, pkgs ? import ../../../.. { inherit system; }
+}:
+{
+  base = import ./base.nix { inherit system pkgs; };
+  plugins = import ./plugins.nix { inherit system pkgs; };
+}
diff --git a/nixos/tests/web-apps/peertube/plugins.nix b/nixos/tests/web-apps/peertube/plugins.nix
new file mode 100644
index 000000000000..c6d8b2cea657
--- /dev/null
+++ b/nixos/tests/web-apps/peertube/plugins.nix
@@ -0,0 +1,85 @@
+import ../../make-test-python.nix ({ pkgs, ... }: {
+  name = "peertube-plugins";
+  meta.maintainers = with pkgs.lib.maintainers; [ a-kenji sbruder ];
+
+  nodes = {
+    server = { lib, pkgs, ... }: {
+      services.peertube = {
+        enable = true;
+        localDomain = "peertube.local";
+        enableWebHttps = false;
+
+        database.createLocally = true;
+        redis.createLocally = true;
+
+        plugins = with pkgs.peertube.plugins; [
+          peertube-plugin-hello-world
+        ];
+      };
+      specialisation = {
+        no-plugins.configuration = {
+          services.peertube.plugins = lib.mkForce [ ];
+        };
+      };
+    };
+  };
+
+  testScript = { nodes, ... }: ''
+    import json
+    import re
+
+
+    def get_config():
+        content = server.succeed("curl --fail http://localhost:9000/")
+        return json.loads(
+            json.loads(
+                '"'
+                + re.search(
+                    r'<script type="application\/javascript">window.PeerTubeServerConfig = "(.*?)"<\/script>',
+                    content,
+                ).group(1)
+                + '"'
+            )
+        )
+
+
+    server.start()
+
+    # This waits for the peertube service starting,
+    # getting stopped by the plugin provisioning script
+    # and starting again.
+    server.wait_for_open_port(9000)
+    server.wait_for_closed_port(9000)
+    server.wait_for_open_port(9000)
+
+    config = get_config()
+
+    plugins = config["plugin"]["registered"]
+    assert len(plugins) == 1
+
+    hello_world_plugin = plugins[0]
+    assert hello_world_plugin["npmName"] == "peertube-plugin-hello-world"
+    assert (
+        hello_world_plugin["version"]
+        == "${pkgs.peertube.plugins.peertube-plugin-hello-world.version}"
+    )
+
+    client_scripts = [
+        f'http://localhost:9000/plugins/hello-world/{hello_world_plugin["version"]}/client-scripts/{script["script"]}'
+        for script in hello_world_plugin["clientScripts"].values()
+    ]
+    server.succeed(f"curl --fail {client_scripts[0]}")
+
+    server.succeed(
+        "${nodes.server.config.system.build.toplevel}/specialisation/no-plugins/bin/switch-to-configuration test >&2"
+    )
+
+    # This again waits for peertube to be restarted
+    server.wait_for_closed_port(9000)
+    server.wait_for_open_port(9000)
+
+    config = get_config()
+
+    assert len(config["plugin"]["registered"]) == 0
+  '';
+})
diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index 56b8a6a4cb88..8adbb3c69d9b 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -109,7 +109,7 @@ in stdenv.mkDerivation rec {
 
   passthru = {
     plugins = callPackage ./plugins { };
-    tests.peertube = nixosTests.peertube;
+    tests = nixosTests.peertube;
   };
 
   meta = with lib; {
