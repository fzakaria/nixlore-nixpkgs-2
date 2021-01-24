From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/tests/modules: add a test for the functionTo type
Date: Sun, 24 Jan 2021 17:04:48 +0000
Message-ID: <110707.patch.43243539b33d@nixpkgs.nixlore.dev>
In-Reply-To: <110707@nixpkgs.nixlore.dev>
References: <110707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110707/commits/43243539b33d8fb0b2d14a3f9b79d6b641b74e2c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 478af112e83df806bd8a51174834d2a130fbdeb9)
---
 lib/tests/modules.sh             |  3 +++
 lib/tests/modules/functionTo.nix | 29 +++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 lib/tests/modules/functionTo.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 309c5311361c..2d3a696e980a 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -262,6 +262,9 @@ checkConfigOutput true config.value.mkbefore ./types-anything/mk-mods.nix
 checkConfigOutput 1 config.value.nested.foo ./types-anything/mk-mods.nix
 checkConfigOutput baz config.value.nested.bar.baz ./types-anything/mk-mods.nix
 
+# Check the merge behaviour of the functionTo type.
+checkConfigOutput "a b" config.result ./functionTo.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/functionTo.nix b/lib/tests/modules/functionTo.nix
new file mode 100644
index 000000000000..591d9a47f93d
--- /dev/null
+++ b/lib/tests/modules/functionTo.nix
@@ -0,0 +1,29 @@
+{ lib, config, ... }:
+
+with lib;
+
+{
+  options = {
+    selector = mkOption {
+      default = _pkgs : [];
+      type = with types; functionTo (listOf str);
+      description = ''
+        Some descriptive text
+      '';
+    };
+
+    result = mkOption {
+      type = types.str;
+      default = toString (config.selector {
+        a = "a";
+        b = "b";
+        c = "c";
+      });
+    };
+  };
+
+  config = lib.mkMerge [
+    { selector = pkgs: [ pkgs.a ]; }
+    { selector = pkgs: [ pkgs.b ]; }
+  ];
+}
