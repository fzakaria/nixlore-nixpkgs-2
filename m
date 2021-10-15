From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/crater: add test
Date: Fri, 15 Oct 2021 23:59:37 +0000
Message-ID: <141822.patch.eb02ba188d55@nixpkgs.nixlore.dev>
In-Reply-To: <141822@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822/commits/eb02ba188d55210d3478b924387edbbb04358f11
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/crater.nix    | 44 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 nixos/tests/crater.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a6eb2c032588..dbde074e84b5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -91,6 +91,7 @@ in
   corerad = handleTest ./corerad.nix {};
   coturn = handleTest ./coturn.nix {};
   couchdb = handleTest ./couchdb.nix {};
+  crater = handleTest ./crater.nix {};
   cri-o = handleTestOn ["x86_64-linux"] ./cri-o.nix {};
   custom-ca = handleTest ./custom-ca.nix {};
   croc = handleTest ./croc.nix {};
diff --git a/nixos/tests/crater.nix b/nixos/tests/crater.nix
new file mode 100644
index 000000000000..851de7d194c4
--- /dev/null
+++ b/nixos/tests/crater.nix
@@ -0,0 +1,44 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "crater";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ matthewcroughan ];
+  };
+
+  nodes = {
+    client = { config, pkgs, ... }: {
+      environment.systemPackages = [ pkgs.curl ];
+    };
+    crater = { config, pkgs, ... }: {
+      services.crater = {
+        enable = true;
+      };
+      networking.firewall.allowedTCPPorts =
+        [
+          # This is the same as the port defined below, via
+          # virtualHosts.crater.listen
+          (builtins.head config.services.httpd.virtualHosts.crater.listen).port
+        ];
+      services.httpd = {
+        virtualHosts.crater.listen =
+          [
+            {
+              "port" = 8070;
+            }
+          ];
+        adminAddr = "itchy@scratchy.xxx";
+      };
+    };
+  };
+  testScript = ''
+    start_all()
+    crater.wait_for_unit("httpd.service")
+    crater.wait_for_unit("phpfpm-crater.service")
+    crater.wait_for_open_port("8070")
+
+    client.wait_for_unit("multi-user.target")
+    with subtest("Check that the Crater webserver can be reached."):
+        assert "<title>Crater - Self Hosted Invoicing Platform</title>" in client.succeed(
+            "curl -sSf http://crater:8070/on-boarding | grep title"
+        )
+  '';
+})
