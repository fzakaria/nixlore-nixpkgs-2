From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/netbox: init
Date: Sun, 13 Mar 2022 23:53:23 +0000
Message-ID: <164057.patch.13dffb14ee62@nixpkgs.nixlore.dev>
In-Reply-To: <164057@nixpkgs.nixlore.dev>
References: <164057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164057/commits/13dffb14ee6281c64cbcc7a13130979919bcfb1e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/netbox.nix    | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/tests/netbox.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e9234d92ec89..ddf95c877bcd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -288,6 +288,7 @@ in
   ndppd = handleTest ./ndppd.nix {};
   nebula = handleTest ./nebula.nix {};
   neo4j = handleTest ./neo4j.nix {};
+  netbox = handleTest ./netbox.nix {};
   netdata = handleTest ./netdata.nix {};
   networking.networkd = handleTest ./networking.nix { networkd = true; };
   networking.scripted = handleTest ./networking.nix { networkd = false; };
diff --git a/nixos/tests/netbox.nix b/nixos/tests/netbox.nix
new file mode 100644
index 000000000000..35858ca72784
--- /dev/null
+++ b/nixos/tests/netbox.nix
@@ -0,0 +1,25 @@
+import ./make-test-python.nix ({ lib, ... }:
+
+with lib;
+
+{
+  name = "netbox";
+  meta.maintainers = with maintainers; [ hexa ];
+
+  nodes.machine = { pkgs, ... }: {
+    networking.extraHosts = ''
+      netbox.example.com ::1
+    '';
+
+    services.netbox = {
+      enable = true;
+      hostname = "netbox.example.com";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("netbox.service")
+    machine.wait_for_open_port("80")
+    machine.succeed("curl --fail http://netbox.example.com/")
+  '';
+})
