From: "David Costa" <david@zarel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixosTests.syncthing: add test of declarative folders and devices
Date: Sun, 11 Dec 2022 17:32:14 +0000
Message-ID: <205653.patch.f184fe90ab3d@nixpkgs.nixlore.dev>
In-Reply-To: <205653@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653/commits/f184fe90ab3db9604f236951e7e2d3f0091a720c
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 .../tests/syncthing/syncthing-declarative.nix | 65 +++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 nixos/tests/syncthing/syncthing-declarative.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4af2a71079a4..3a071ccf07a9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -607,6 +607,7 @@ in {
   syncthing = handleTest ./syncthing/syncthing.nix {};
   syncthing-init = handleTest ./syncthing/syncthing-init.nix {};
   syncthing-relay = handleTest ./syncthing/syncthing-relay.nix {};
+  syncthing-declarative = handleTest ./syncthing/syncthing-declarative.nix {};
   systemd = handleTest ./systemd.nix {};
   systemd-analyze = handleTest ./systemd-analyze.nix {};
   systemd-binfmt = handleTestOn ["x86_64-linux"] ./systemd-binfmt.nix {};
diff --git a/nixos/tests/syncthing/syncthing-declarative.nix b/nixos/tests/syncthing/syncthing-declarative.nix
new file mode 100644
index 000000000000..c5ae55012413
--- /dev/null
+++ b/nixos/tests/syncthing/syncthing-declarative.nix
@@ -0,0 +1,65 @@
+import ../make-test-python.nix ({ lib, pkgs, ... }:
+  let
+    genNodeId = name: pkgs.runCommand "syncthing-test-certs-${name}" { } ''
+      mkdir -p $out
+      ${pkgs.syncthing}/bin/syncthing generate --config=$out
+      ${pkgs.libxml2}/bin/xmllint --xpath 'string(configuration/device/@id)' $out/config.xml > $out/id
+    '';
+    idA = genNodeId "a";
+    idB = genNodeId "b";
+  in
+  {
+    name = "syncthing";
+    meta.maintainers = with pkgs.lib.maintainers; [ zarelit ];
+
+    nodes = {
+      a = {
+        services.syncthing = {
+          enable = true;
+          openDefaultPorts = true;
+          cert = "${idA}/cert.pem";
+          key = "${idA}/key.pem";
+          devices.b = {
+            id = lib.fileContents "${idB}/id";
+          };
+          folders.foo = {
+            path = "/var/lib/syncthing/foo";
+            devices = [ "b" ];
+          };
+        };
+      };
+      b = {
+        services.syncthing = {
+          enable = true;
+          openDefaultPorts = true;
+          cert = "${idB}/cert.pem";
+          key = "${idB}/key.pem";
+          devices.a = {
+            id = lib.fileContents "${idA}/id";
+          };
+          folders.foo = {
+            path = "/var/lib/syncthing/foo";
+            devices = [ "a" ];
+          };
+        };
+      };
+    };
+
+    testScript = ''
+      start_all()
+
+      a.wait_for_unit("syncthing.service")
+      b.wait_for_unit("syncthing.service")
+      a.wait_for_open_port(22000)
+      b.wait_for_open_port(22000)
+
+      a.wait_for_file("/var/lib/syncthing/foo")
+      b.wait_for_file("/var/lib/syncthing/foo")
+
+      a.succeed("echo a2b > /var/lib/syncthing/foo/a2b")
+      b.succeed("echo b2a > /var/lib/syncthing/foo/b2a")
+
+      a.wait_for_file("/var/lib/syncthing/foo/b2a")
+      b.wait_for_file("/var/lib/syncthing/foo/a2b")
+    '';
+  })
