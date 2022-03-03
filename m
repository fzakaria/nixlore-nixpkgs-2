From: "Ember 'n0emis' Keske" <git@n0emis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/netbox: add nixos test
Date: Thu, 03 Mar 2022 13:32:30 +0000
Message-ID: <162624.patch.313b1dc9d02e@nixpkgs.nixlore.dev>
In-Reply-To: <162624@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624/commits/313b1dc9d02e90a30f8c82cc36363e8448f2448b
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/web-apps/netbox.nix          | 30 ++++++++++++++++++++++++
 pkgs/servers/web-apps/netbox/default.nix |  5 ++++
 3 files changed, 36 insertions(+)
 create mode 100644 nixos/tests/web-apps/netbox.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cb6089983f8c..ffccb6b44660 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -341,6 +341,7 @@ in
   networking.networkd = handleTest ./networking.nix { networkd = true; };
   networking.scripted = handleTest ./networking.nix { networkd = false; };
   specialisation = handleTest ./specialisation.nix {};
+  netbox = handleTest ./web-apps/netbox.nix {};
   # TODO: put in networking.nix after the test becomes more complete
   networkingProxy = handleTest ./networking-proxy.nix {};
   nextcloud = handleTest ./nextcloud {};
diff --git a/nixos/tests/web-apps/netbox.nix b/nixos/tests/web-apps/netbox.nix
new file mode 100644
index 000000000000..95f24029ec92
--- /dev/null
+++ b/nixos/tests/web-apps/netbox.nix
@@ -0,0 +1,30 @@
+import ../make-test-python.nix ({ lib, pkgs, ... }: {
+  name = "netbox";
+
+  meta = with lib.maintainers; {
+    maintainers = [ n0emis ];
+  };
+
+  machine = { ... }: {
+    services.netbox = {
+      enable = true;
+      secretKeyFile = pkgs.writeText "secret" ''
+        abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789
+      '';
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("netbox.target")
+    machine.wait_until_succeeds("journalctl --since -1m --unit netbox --grep Listening")
+
+    with subtest("Home screen loads"):
+        machine.succeed(
+            "curl -sSfL http://[::1]:8001 | grep '<title>Home | NetBox</title>'"
+        )
+
+    with subtest("Staticfiles are generated"):
+        machine.succeed("test -e /var/lib/netbox/static/netbox.js")
+  '';
+})
diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
index 9ae6a520e968..a8abcf9d8573 100644
--- a/pkgs/servers/web-apps/netbox/default.nix
+++ b/pkgs/servers/web-apps/netbox/default.nix
@@ -1,6 +1,7 @@
 { lib
 , pkgs
 , fetchFromGitHub
+, nixosTests
 , python3
 
 , plugins ? ps: [] }:
@@ -101,6 +102,10 @@ py.pkgs.buildPythonApplication rec {
     passthru = {
       # PYTHONPATH of all dependencies used by the package
       pythonPath = python3.pkgs.makePythonPath propagatedBuildInputs;
+
+      tests = {
+        inherit (nixosTests) netbox;
+      };
     };
 
     meta = with lib; {
