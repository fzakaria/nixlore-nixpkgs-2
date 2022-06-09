From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/test/modules: Add matrix.nix test case
Date: Thu, 09 Jun 2022 19:40:56 +0000
Message-ID: <177080.patch.8c74459c6e2e@nixpkgs.nixlore.dev>
In-Reply-To: <177080@nixpkgs.nixlore.dev>
References: <177080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177080/commits/8c74459c6e2e1efe0131bc9d2debe930e1d01680
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh         |  1 +
 lib/tests/modules/matrix.nix | 38 ++++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 lib/tests/modules/matrix.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 487fcd93641b..39d510525441 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -332,6 +332,7 @@ checkConfigOutput 'ok' config.freeformItems.foo.bar ./adhoc-freeformType-survive
 # Anonymous submodules don't get nixed by import resolution/deduplication
 # because of an `extendModules` bug, issue 168767.
 checkConfigOutput '^1$' config.sub.specialisation.value ./extendModules-168767-imports.nix
+checkConfigOutput '^{ cookie = "accept"; pill = "red"; }$' config.result ./matrix.nix
 
 cat <<EOF
 ====== module tests ======
diff --git a/lib/tests/modules/matrix.nix b/lib/tests/modules/matrix.nix
new file mode 100644
index 000000000000..ae33a0d79cf8
--- /dev/null
+++ b/lib/tests/modules/matrix.nix
@@ -0,0 +1,38 @@
+{ config, lib, extendModules, ... }:
+let
+  inherit (lib) mkOption types;
+
+  extendModule = module: extendModules { modules = [ module ]; };
+
+  choice = choice@{ name, ... }: {
+    options = {
+      value = mkOption {
+        type = types.lazyAttrsOf (extendModule ({ })).type;
+      };
+    };
+  };
+in
+{
+  options = {
+    matrix = mkOption {
+      type = types.lazyAttrsOf (types.submodule choice);
+      default = { };
+    };
+
+    items = mkOption {
+      type = types.attrsOf types.str;
+    };
+
+    result = mkOption {
+      default =
+        let ds = x: lib.deepSeq x x;
+        in ds config.matrix.cookie.value.accept.matrix.pill.value.red.items;
+    };
+  };
+  config = {
+    matrix.pill.value.blue.items.pill = "blue";
+    matrix.pill.value.red.items.pill = "red";
+    matrix.cookie.value.accept.items.cookie = "accept";
+    matrix.cookie.value.reject.items.cookie = "reject";
+  };
+}
