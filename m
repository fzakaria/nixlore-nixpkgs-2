From: "TheSola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.containers-after: init
Date: Mon, 24 Jan 2022 13:05:27 +0000
Message-ID: <156509.patch.a7f31089a756@nixpkgs.nixlore.dev>
In-Reply-To: <156509@nixpkgs.nixlore.dev>
References: <156509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156509/commits/a7f31089a7560b265b7ad52b2f73d3192c0043e1
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/containers-after.nix | 79 ++++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 nixos/tests/containers-after.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7959fe5bb184..4f2a083562f4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -80,6 +80,7 @@ in
   cockroachdb = handleTestOn ["x86_64-linux"] ./cockroachdb.nix {};
   collectd = handleTest ./collectd.nix {};
   consul = handleTest ./consul.nix {};
+  containers-after = handleTest ./containers-after.nix {};
   containers-bridge = handleTest ./containers-bridge.nix {};
   containers-custom-pkgs.nix = handleTest ./containers-custom-pkgs.nix {};
   containers-ephemeral = handleTest ./containers-ephemeral.nix {};
diff --git a/nixos/tests/containers-after.nix b/nixos/tests/containers-after.nix
new file mode 100644
index 000000000000..59ee0d7d7914
--- /dev/null
+++ b/nixos/tests/containers-after.nix
@@ -0,0 +1,79 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "containers-after";
+  meta = {
+    maintainers = with lib.maintainers; [ thesola10 ];
+  };
+
+  machine =
+    { lib, ... }:
+    {
+      virtualisation.vlans = [];
+
+      systemd.tmpfiles.rules = [
+        "d /run/dest 1777 root root -"
+      ];
+
+      networking.bridges.br0.interfaces = [];
+      networking.interfaces.br0.ipv4.addresses = [
+        { address = "10.10.0.254"; prefixLength = 24; }
+      ];
+
+      containers.before = {
+        autoStart = true;
+        privateNetwork = true;
+        localAddress = "10.10.0.1/24";
+        hostBridge = "br0";
+
+        config = { lib, ... }:
+        {
+          networking.firewall.extraCommands = ''
+            iptables -A INPUT -s 10.10.0.0/24 -j ACCEPT
+          '';
+          services.darkhttpd = {
+            enable = true;
+            address = "10.10.0.1";
+            rootDir = ./common/webroot;
+          };
+        };
+      };
+
+      containers.after = {
+        autoStart = true;
+        privateNetwork = true;
+        startAfter = [ "container@before.service" ];
+        localAddress = "10.10.0.2/24";
+        hostBridge = "br0";
+        bindMounts."/dest" = {
+          hostPath = "/run/dest";
+          isReadOnly = false;
+        };
+
+        config = { lib, ... }:
+        {
+          networking.firewall.extraCommands = ''
+            iptables -A INPUT -s 10.10.0.0/24 -j ACCEPT
+          '';
+          systemd.services."fetchBefore" =
+            { path = with pkgs; [ wget ];
+              wantedBy = [ "default.target" ];
+              enable = true;
+              serviceConfig =
+              { ExecStart = pkgs.writeShellScript "run.sh" ''
+                  wget http://10.10.0.1/news-rss.xml -O /dest/news-rss.xml
+                '';
+                Restart = "no";
+                Type = "oneshot";
+              };
+            };
+        };
+      };
+    };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("default.target")
+
+    with subtest("Check if containers were started in the correct order"):
+        machine.succeed("diff ${./common/webroot/news-rss.xml} /run/dest/news-rss.xml")
+  '';
+})
