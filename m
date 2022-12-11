From: "David Costa" <david@zarel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] syncthing: add test with untrusted node
Date: Sun, 11 Dec 2022 17:32:17 +0000
Message-ID: <205653.patch.f156546bea16@nixpkgs.nixlore.dev>
In-Reply-To: <205653@nixpkgs.nixlore.dev>
References: <205653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205653/commits/f156546bea16b8d5858e10dd9fca949f842f8581
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tests/syncthing/syncthing-declarative.nix | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/nixos/tests/syncthing/syncthing-declarative.nix b/nixos/tests/syncthing/syncthing-declarative.nix
index e84881097854..bbd6db1ed23b 100644
--- a/nixos/tests/syncthing/syncthing-declarative.nix
+++ b/nixos/tests/syncthing/syncthing-declarative.nix
@@ -8,6 +8,7 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
     idA = genNodeId "a";
     idB = genNodeId "b";
     idC = genNodeId "c";
+    testPasswordFile = pkgs.writeText "syncthing-test-password" "it's a secret";
   in
   {
     name = "syncthing";
@@ -27,6 +28,13 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
               path = "/var/lib/syncthing/foo";
               devices = [ "b" "c" ];
             };
+            bar = {
+              path = "/var/lib/syncthing/bar";
+              devices = [ "c" ];
+              encryptionPasswordFiles = {
+                c = "${testPasswordFile}";
+              };
+            };
           };
         };
       };
@@ -43,6 +51,13 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
               path = "/var/lib/syncthing/foo";
               devices = [ "a" "c" ];
             };
+            bar = {
+              path = "/var/lib/syncthing/bar";
+              devices = [ "c" ];
+              encryptionPasswordFiles = {
+                c = "${testPasswordFile}";
+              };
+            };
           };
         };
       };
@@ -59,6 +74,11 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
               path = "/var/lib/syncthing/foo";
               devices = [ "a" "b" ];
             };
+            bar = {
+              path = "/var/lib/syncthing/bar";
+              devices = [ "a" "b" ];
+              type = "receiveencrypted";
+            };
           };
         };
       };
@@ -89,5 +109,15 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
       # Foo on C is trusted, check content of file matches
       c.succeed("grep a2bc /var/lib/syncthing/foo/a2bc")
       c.succeed("grep b2ac /var/lib/syncthing/foo/b2ac")
+
+      # Write something in Bar
+      a.succeed("echo plaincontent > /var/lib/syncthing/bar/plainname")
+
+      # B should be able to decrypt, check that content of file matches
+      b.wait_for_file("/var/lib/syncthing/bar/plainname")
+      b.succeed("grep plaincontent /var/lib/syncthing/bar/plainname")
+
+      # Bar on C is untrusted, check that content is not in cleartext
+      c.fail("grep -R plaincontent /var/lib/syncthing/bar")
     '';
   })
