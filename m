From: "agentx3" <thepuzzlegang.agent@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Added tests for docker-network.nix
Date: Wed, 13 Sep 2023 23:39:36 +0000
Message-ID: <255035.patch.24caee8deb9e@nixpkgs.nixlore.dev>
In-Reply-To: <255035@nixpkgs.nixlore.dev>
References: <255035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255035/commits/24caee8deb9ed0e52c04da2388dd4993483656cc
X-GitHub-Login: agentx3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix      |  1 +
 nixos/tests/docker-network.nix | 37 ++++++++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 nixos/tests/docker-network.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6201045b54cc..2456a9f4c911 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -239,6 +239,7 @@ in {
   doas = handleTest ./doas.nix {};
   docker = handleTestOn ["aarch64-linux" "x86_64-linux"] ./docker.nix {};
   docker-rootless = handleTestOn ["aarch64-linux" "x86_64-linux"] ./docker-rootless.nix {};
+  docker-network = handleTestOn [ "x86_64-linux" ] ./docker-network.nix { };
   docker-registry = handleTest ./docker-registry.nix {};
   docker-tools = handleTestOn ["x86_64-linux"] ./docker-tools.nix {};
   docker-tools-cross = handleTestOn ["x86_64-linux" "aarch64-linux"] ./docker-tools-cross.nix {};
diff --git a/nixos/tests/docker-network.nix b/nixos/tests/docker-network.nix
new file mode 100644
index 000000000000..23dde09d97ad
--- /dev/null
+++ b/nixos/tests/docker-network.nix
@@ -0,0 +1,37 @@
+# This test runs docker and checks if simple container starts
+
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "docker-network";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ agentx3 ];
+  };
+
+  nodes = {
+    docker_network =
+      { pkgs, ... }:
+      {
+        virtualisation.docker.enable = true;
+        virtualisation.docker.autoPrune.enable = true;
+        virtualisation.docker.package = pkgs.docker;
+        virtualisation.docker.networks = {
+          "fooNetwork" = {
+            enable = true;
+            driver = "bridge";
+            label = {
+              foo = "bar";
+            };
+            subnet = [ "172.30.0.0/24" ];
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    docker_network.start()
+    docker_network.wait_for_unit("docker-network-fooNetwork.service")
+
+    docker_network.succeed("${pkgs.docker}/bin/docker network ls | grep fooNetwork")
+    docker_network.succeed("${pkgs.docker}/bin/docker network inspect fooNetwork | ${pkgs.jq}/bin/jq '.[0].Driver' | grep bridge")
+    docker_network.succeed('[ $(${pkgs.docker}/bin/docker network inspect fooNetwork | ${pkgs.jq}/bin/jq -r \'.[0].IPAM.Config[0].Subnet\') = "172.30.0.0/24" ]')
+  '';
+})
