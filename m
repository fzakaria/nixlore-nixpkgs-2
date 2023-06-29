From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.jool: init
Date: Thu, 29 Jun 2023 18:10:57 +0000
Message-ID: <240576.patch.7770339447b4@nixpkgs.nixlore.dev>
In-Reply-To: <240576@nixpkgs.nixlore.dev>
References: <240576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240576/commits/7770339447b44a0e278db04571817bf952c44803
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/jool.nix      | 64 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 nixos/tests/jool.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1b90b3e13807..223384ae2839 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -380,6 +380,7 @@ in {
   jibri = handleTest ./jibri.nix {};
   jirafeau = handleTest ./jirafeau.nix {};
   jitsi-meet = handleTest ./jitsi-meet.nix {};
+  jool = handleTest ./jool.nix {};
   k3s = handleTest ./k3s {};
   kafka = handleTest ./kafka.nix {};
   kanidm = handleTest ./kanidm.nix {};
diff --git a/nixos/tests/jool.nix b/nixos/tests/jool.nix
new file mode 100644
index 000000000000..a4cd57f84e5d
--- /dev/null
+++ b/nixos/tests/jool.nix
@@ -0,0 +1,64 @@
+import ./make-test-python.nix ({lib, pkgs, ... }: {
+  name = "jool";
+
+  meta.maintainers = with lib.maintainers; [ apfelkuchen6 ];
+
+  nodes = {
+    plat = { self, config, pkgs, ... }: {
+      virtualisation.vlans = [ 1 2 ];
+      networking = {
+        useNetworkd = true;
+        useDHCP = false;
+        firewall.enable = false;
+      };
+      systemd.network.networks = {
+        "01-eth1" = {
+          name = "eth1";
+          address = [ "2001:db8::64/64" ];
+        };
+        "02-legacynet" = {
+          name = "eth2";
+          address = [ "172.16.0.64/24" ];
+        };
+      };
+      services.jool-nat64.enable = true;
+    };
+    client = {
+      virtualisation.vlans = [ 1 ];
+      networking = {
+        useNetworkd = true;
+        useDHCP = false;
+      };
+      systemd.network.networks."01-lan" = {
+        name = "eth1";
+        address = [ "2001:db8::1/64" ];
+        routes = [{
+          routeConfig = {
+            Gateway = "2001:db8::64";
+            Destination = "64:ff9b::/96";
+          };
+        }];
+      };
+    };
+    legacy = {
+      virtualisation.vlans = [ 2 ];
+      networking = {
+        useNetworkd = true;
+        useDHCP = false;
+      };
+      systemd.network.networks."02-legacynet" = {
+        name = "eth1";
+        address = [ "172.16.0.2/24" ];
+      };
+    };
+  };
+  testScript = ''
+    start_all()
+    plat.wait_for_unit("systemd-networkd-wait-online.service")
+    legacy.wait_for_unit("systemd-networkd-wait-online.service")
+    client.wait_for_unit("systemd-networkd-wait-online.service")
+    plat.wait_for_unit("jool-nat64-default.service");
+
+    client.succeed("ping -c 1 64:ff9b::172.16.0.2")
+  '';
+})
