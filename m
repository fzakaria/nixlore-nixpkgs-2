From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/tests: Add test for submodule name/names arguments
Date: Mon, 07 Sep 2020 17:27:51 +0000
Message-ID: <97378.patch.dcc0b205c542@nixpkgs.nixlore.dev>
In-Reply-To: <97378@nixpkgs.nixlore.dev>
References: <97378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97378/commits/dcc0b205c54298dfbe15c1866eab5905d1a5346f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                 |  5 +++++
 lib/tests/modules/submodule-name.nix | 14 ++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 lib/tests/modules/submodule-name.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index cfe474d4ded2..1335573a83ce 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -262,6 +262,11 @@ checkConfigOutput true config.value.mkbefore ./types-anything/mk-mods.nix
 checkConfigOutput 1 config.value.nested.foo ./types-anything/mk-mods.nix
 checkConfigOutput baz config.value.nested.bar.baz ./types-anything/mk-mods.nix
 
+# Check that submodules receive the name and names arguments
+checkConfigOutput bar config.value.foo.bar.name ./submodule-name.nix
+checkConfigOutput bar config.value.foo.bar.nameStack.0 ./submodule-name.nix
+checkConfigOutput foo config.value.foo.bar.nameStack.1 ./submodule-name.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/submodule-name.nix b/lib/tests/modules/submodule-name.nix
new file mode 100644
index 000000000000..24c7d069e6e4
--- /dev/null
+++ b/lib/tests/modules/submodule-name.nix
@@ -0,0 +1,14 @@
+{ lib, ... }:
+let inherit (lib) types;
+in {
+  options.value = lib.mkOption {
+    type = types.attrsOf (types.attrsOf (types.submodule ({ name, nameStack, ... }: {
+      options.name = lib.mkOption { default = name; };
+      options.nameStack = lib.mkOption { default = nameStack; };
+    })));
+  };
+
+  config.value = {
+    foo.bar = {};
+  };
+}
