From: "Luiz Ribeiro" <luizribeiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs.format.toml: introduce test for checking semantics
Date: Tue, 25 Jul 2023 20:38:06 +0000
Message-ID: <245440.patch.ffb9b68bd362@nixpkgs.nixlore.dev>
In-Reply-To: <245440@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440/commits/ffb9b68bd3629d81d082193db000959039347518
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/tests/formats.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 80df247f7b6a..b7e958565ca6 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -219,6 +219,35 @@ in runBuildTests {
     '';
   };
 
+  # see https://github.com/NixOS/nixpkgs/issues/237521 for this particular test
+  testTomlSemantics = {
+    drv = evalFormat formats.toml {} {
+      processors = {
+        override = [
+          { tags = { cluster = "staging"; }; }
+        ];
+        rename = [
+          {
+            replace = [
+              { dest = "ceph_telegraf_check"; measurement = "exec"; }
+            ];
+          }
+        ];
+      };
+    };
+    expected = ''
+      [processors]
+      [[processors.override]]
+      [processors.override.tags]
+      cluster = "staging"
+
+      [[processors.rename]]
+      [[processors.rename.replace]]
+      dest = "ceph_telegraf_check"
+      measurement = "exec"
+    '';
+  };
+
   # This test is responsible for
   #   1. testing type coercions
   #   2. providing a more readable example test
