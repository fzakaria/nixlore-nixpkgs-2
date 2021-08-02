From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib/tests: Add tests for emptyValue
Date: Mon, 02 Aug 2021 20:15:13 +0000
Message-ID: <132448.patch.a7b5322e4ebb@nixpkgs.nixlore.dev>
In-Reply-To: <132448@nixpkgs.nixlore.dev>
References: <132448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132448/commits/a7b5322e4ebb2db25ea4ad24da3305861ada00bf
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh              |  9 +++++++++
 lib/tests/modules/emptyValues.nix | 24 ++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 lib/tests/modules/emptyValues.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 590937da5b8f..8746d88b6081 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -284,6 +284,15 @@ checkConfigOutput '^"a b"$' config.resultFoo ./declare-variants.nix ./define-var
 checkConfigOutput '^"a y z"$' config.resultFooBar ./declare-variants.nix ./define-variant.nix
 checkConfigOutput '^"a b c"$' config.resultFooFoo ./declare-variants.nix ./define-variant.nix
 
+## emptyValue's
+checkConfigOutput "[ ]" config.list ./emptyValues.nix
+checkConfigOutput "{ }" config.attrs ./emptyValues.nix
+checkConfigOutput "null" config.null ./emptyValues.nix
+checkConfigOutput "{ }" config.submodule ./emptyValues.nix
+# These types don't have empty values
+checkConfigError 'The option .int. is used but not defined' config.int ./emptyValues.nix
+checkConfigError 'The option .nonEmptyList. is used but not defined' config.nonEmptyList ./emptyValues.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/emptyValues.nix b/lib/tests/modules/emptyValues.nix
new file mode 100644
index 000000000000..767d6455360b
--- /dev/null
+++ b/lib/tests/modules/emptyValues.nix
@@ -0,0 +1,24 @@
+{ lib, ... }: {
+
+  options = {
+    int = lib.mkOption {
+      type = lib.types.int;
+    };
+    list = lib.mkOption {
+      type = lib.types.listOf lib.types.int;
+    };
+    nonEmptyList = lib.mkOption {
+      type = lib.types.nonEmptyListOf lib.types.int;
+    };
+    attrs = lib.mkOption {
+      type = lib.types.attrsOf lib.types.int;
+    };
+    null = lib.mkOption {
+      type = lib.types.nullOr lib.types.int;
+    };
+    submodule = lib.mkOption {
+      type = lib.types.submodule {};
+    };
+  };
+
+}
