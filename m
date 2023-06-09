From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/sane: add tests for sane/sane-net/saned
Date: Fri, 09 Jun 2023 15:56:56 +0000
Message-ID: <236869.patch.37e3fc28dd0e@nixpkgs.nixlore.dev>
In-Reply-To: <236869@nixpkgs.nixlore.dev>
References: <236869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236869/commits/37e3fc28dd0e39cd30ef133b9cc78e71bf52698c
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use the `test` backend to verify, whether listing scanner devices works at all
- use the `net` backend to verify, whether listing remote scanners works
- use `saned` to provide remote scanners to a `net` backend
---
 nixos/tests/all-tests.nix      |  1 +
 nixos/tests/saned-sane-net.nix | 62 ++++++++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 nixos/tests/saned-sane-net.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e597a26f31bb..a699e82fba0e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -664,6 +664,7 @@ in {
   sabnzbd = handleTest ./sabnzbd.nix {};
   samba = handleTest ./samba.nix {};
   samba-wsdd = handleTest ./samba-wsdd.nix {};
+  sane = handleTest ./saned-sane-net.nix {};
   sanoid = handleTest ./sanoid.nix {};
   schleuder = handleTest ./schleuder.nix {};
   sddm = handleTest ./sddm.nix {};
diff --git a/nixos/tests/saned-sane-net.nix b/nixos/tests/saned-sane-net.nix
new file mode 100644
index 000000000000..29615c770a94
--- /dev/null
+++ b/nixos/tests/saned-sane-net.nix
@@ -0,0 +1,62 @@
+# integration tests for saned/sane-net functionality
+# saned is a daemon which provides remote-access to scanners
+# sane-net is a sane backend, which connects to remote saned instances
+let
+  serverAddress = "192.168.1.1";
+  clientAddress = "192.168.1.2";
+in
+import ./make-test-python.nix ({ pkgs, ...} : {
+  name = "saned-sane-net";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ eliasp ];
+  };
+
+  nodes.server = { pkgs, lib, ... }:
+    {
+      networking.interfaces.eth1.ipv4.addresses = lib.mkForce [{
+        address = serverAddress;
+        prefixLength = 24;
+      }];
+      hardware.sane = {
+        enable = true;
+        enabledDefaultBackends = ["test"];
+      };
+      services.saned = {
+        enable = true;
+        openFirewall = true;
+      };
+    };
+  nodes.client = { pkgs, lib, ... }:
+    {
+      networking.interfaces.eth1.ipv4.addresses = lib.mkForce [{
+        address = clientAddress;
+        prefixLength = 24;
+      }];
+      hardware.sane = {
+        enable = true;
+        enabledDefaultBackends = ["test" "net"];
+        remoteHosts = [serverAddress];
+      };
+    };
+
+  testScript = ''
+    start_all()
+    server.wait_for_unit("saned.socket")
+    client.wait_for_unit("network.target")
+    # scanimage lists two test scanners
+    deviceList = client.succeed('scanimage -p -L')
+    assert "device `test:0' is a Noname frontend-tester virtual device" in deviceList
+    assert "device `test:1' is a Noname frontend-tester virtual device" in deviceList
+
+    # scanimage lists two remote test scanners
+    assert "device `net:${serverAddress}:test:0' is a Noname frontend-tester virtual device" in deviceList
+    assert "device `net:${serverAddress}:test:1' is a Noname frontend-tester virtual device" in deviceList
+
+    server.block()
+    deviceList = client.succeed('scanimage -p -L')
+
+    # scanimage doesn't list two remote test scanners
+    assert "device `net:${serverAddress}:test:0' is a Noname frontend-tester virtual device" not in deviceList
+    assert "device `net:${serverAddress}:test:1' is a Noname frontend-tester virtual device" not in deviceList
+  '';
+})
