From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib/tests: test recursive type error message
Date: Thu, 29 Dec 2022 12:45:01 +0000
Message-ID: <208227.patch.aa7852fd389f@nixpkgs.nixlore.dev>
In-Reply-To: <208227@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227/commits/aa7852fd389f520de32e8c0773198b63e9eb459e
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                         |  3 +++
 lib/tests/modules/declare-recursive-type.nix | 14 ++++++++++++++
 lib/tests/modules/default.nix                |  5 ++++-
 3 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/declare-recursive-type.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index cde4da643937..a3de843061fe 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -358,6 +358,9 @@ checkConfigOutput '^"The option `a\.b. defined in `.*/doRename-warnings\.nix. ha
   config.result \
   ./doRename-warnings.nix
 
+# Recursive types using `either` fail with an error mentioning `types.recursive`
+checkConfigError 'types\.recursive' docOptions ./declare-recursive-type.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/declare-recursive-type.nix b/lib/tests/modules/declare-recursive-type.nix
new file mode 100644
index 000000000000..2693bd6a7458
--- /dev/null
+++ b/lib/tests/modules/declare-recursive-type.nix
@@ -0,0 +1,14 @@
+{ lib, ... }:
+
+{
+  options = {
+    value = lib.mkOption {
+      type = with lib.types; let
+        t = oneOf [ str (attrsOf t) ];
+      in t // {
+        description = "a recursive type";
+      };
+      description = "a value";
+    };
+  };
+}
diff --git a/lib/tests/modules/default.nix b/lib/tests/modules/default.nix
index 5b0947104198..dc924c441ef4 100644
--- a/lib/tests/modules/default.nix
+++ b/lib/tests/modules/default.nix
@@ -1,8 +1,11 @@
 { lib ? import ../.., modules ? [] }:
 
-{
+let
   inherit (lib.evalModules {
     inherit modules;
     specialArgs.modulesPath = ./.;
   }) config options;
+in {
+  inherit config options;
+  docOptions = lib.optionAttrSetToDocList options;
 }
