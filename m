From: "David Costa" <david@zarel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixosTests.syncthing: test integrity of shared file
Date: Sun, 11 Dec 2022 17:32:15 +0000
Message-ID: <205653.patch.315147549c58@nixpkgs.nixlore.dev>
In-Reply-To: <205653@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653/commits/315147549c587daff4f51b8b829c389648f02960
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tests/syncthing/syncthing-declarative.nix | 58 ++++++++++++++-----
 1 file changed, 43 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/syncthing/syncthing-declarative.nix b/nixos/tests/syncthing/syncthing-declarative.nix
index c5ae55012413..e84881097854 100644
--- a/nixos/tests/syncthing/syncthing-declarative.nix
+++ b/nixos/tests/syncthing/syncthing-declarative.nix
@@ -7,6 +7,7 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
     '';
     idA = genNodeId "a";
     idB = genNodeId "b";
+    idC = genNodeId "c";
   in
   {
     name = "syncthing";
@@ -19,12 +20,13 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
           openDefaultPorts = true;
           cert = "${idA}/cert.pem";
           key = "${idA}/key.pem";
-          devices.b = {
-            id = lib.fileContents "${idB}/id";
-          };
-          folders.foo = {
-            path = "/var/lib/syncthing/foo";
-            devices = [ "b" ];
+          devices.b.id = lib.fileContents "${idB}/id";
+          devices.c.id = lib.fileContents "${idC}/id";
+          folders = {
+            foo = {
+              path = "/var/lib/syncthing/foo";
+              devices = [ "b" "c" ];
+            };
           };
         };
       };
@@ -34,12 +36,29 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
           openDefaultPorts = true;
           cert = "${idB}/cert.pem";
           key = "${idB}/key.pem";
-          devices.a = {
-            id = lib.fileContents "${idA}/id";
+          devices.a.id = lib.fileContents "${idA}/id";
+          devices.c.id = lib.fileContents "${idC}/id";
+          folders = {
+            foo = {
+              path = "/var/lib/syncthing/foo";
+              devices = [ "a" "c" ];
+            };
           };
-          folders.foo = {
-            path = "/var/lib/syncthing/foo";
-            devices = [ "a" ];
+        };
+      };
+      c = {
+        services.syncthing = {
+          enable = true;
+          openDefaultPorts = true;
+          cert = "${idC}/cert.pem";
+          key = "${idC}/key.pem";
+          devices.a.id = lib.fileContents "${idA}/id";
+          devices.b.id = lib.fileContents "${idB}/id";
+          folders = {
+            foo = {
+              path = "/var/lib/syncthing/foo";
+              devices = [ "a" "b" ];
+            };
           };
         };
       };
@@ -50,16 +69,25 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
 
       a.wait_for_unit("syncthing.service")
       b.wait_for_unit("syncthing.service")
+      c.wait_for_unit("syncthing.service")
       a.wait_for_open_port(22000)
       b.wait_for_open_port(22000)
+      c.wait_for_open_port(22000)
 
       a.wait_for_file("/var/lib/syncthing/foo")
       b.wait_for_file("/var/lib/syncthing/foo")
+      c.wait_for_file("/var/lib/syncthing/foo")
+
+      a.succeed("echo a2bc > /var/lib/syncthing/foo/a2bc")
+      b.succeed("echo b2ac > /var/lib/syncthing/foo/b2ac")
 
-      a.succeed("echo a2b > /var/lib/syncthing/foo/a2b")
-      b.succeed("echo b2a > /var/lib/syncthing/foo/b2a")
+      a.wait_for_file("/var/lib/syncthing/foo/b2ac")
+      b.wait_for_file("/var/lib/syncthing/foo/a2bc")
+      c.wait_for_file("/var/lib/syncthing/foo/b2ac")
+      c.wait_for_file("/var/lib/syncthing/foo/a2bc")
 
-      a.wait_for_file("/var/lib/syncthing/foo/b2a")
-      b.wait_for_file("/var/lib/syncthing/foo/a2b")
+      # Foo on C is trusted, check content of file matches
+      c.succeed("grep a2bc /var/lib/syncthing/foo/a2bc")
+      c.succeed("grep b2ac /var/lib/syncthing/foo/b2ac")
     '';
   })
