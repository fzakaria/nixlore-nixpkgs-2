From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: Allow options in _module.args
Date: Thu, 02 Jun 2022 18:36:29 +0000
Message-ID: <175976.patch.93b63d514aca@nixpkgs.nixlore.dev>
In-Reply-To: <175976@nixpkgs.nixlore.dev>
References: <175976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175976/commits/93b63d514aca6831def8b5c104d816aa0c6e412d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                               |  4 +++-
 lib/tests/modules.sh                          |  2 ++
 .../issue-53458-module-args-freeformType.nix  | 20 +++++++++++++++++++
 3 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/issue-53458-module-args-freeformType.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 0bbf9d43c575..8b8d50ff79c0 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -157,7 +157,9 @@ rec {
             # support for that, in turn it's lazy in its values. This means e.g.
             # a `_module.args.pkgs = import (fetchTarball { ... }) {}` won't
             # start a download when `pkgs` wasn't evaluated.
-            type = types.lazyAttrsOf types.raw;
+            type = types.submodule {
+              freeformType = types.lazyAttrsOf types.raw;
+            };
             # Only render documentation once at the root of the option tree,
             # not for all individual submodules.
             # Allow merging option decls to make this internal regardless.
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 487fcd93641b..79142e8b282d 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -252,6 +252,8 @@ checkConfigOutput '/freeform-submodules.nix"$' config.fooDeclarations.0 ./freefo
 # freeformTypes can get merged using `types.type`, including submodules
 checkConfigOutput '^10$' config.free.xxx.foo ./freeform-submodules.nix
 checkConfigOutput '^10$' config.free.yyy.bar ./freeform-submodules.nix
+# _module.args (https://github.com/NixOS/nixpkgs/issues/53458#issuecomment-1144640686)
+checkConfigOutput '^\[ "one" "two" \]$' config.result ./issue-53458-module-args-freeformType.nix
 
 ## types.anything
 # Check that attribute sets are merged recursively
diff --git a/lib/tests/modules/issue-53458-module-args-freeformType.nix b/lib/tests/modules/issue-53458-module-args-freeformType.nix
new file mode 100644
index 000000000000..999bdda4f8b4
--- /dev/null
+++ b/lib/tests/modules/issue-53458-module-args-freeformType.nix
@@ -0,0 +1,20 @@
+{ lib, ... }:
+# test framework doesn't do eval deeply for us, so here we go
+let ds = x: lib.deepSeq x x;
+in
+{
+  imports = [
+    ({
+      options._module.args.canMerge = lib.mkOption {
+        type = lib.types.attrsOf lib.types.str;
+      };
+    })
+    ({ _module.args.canMerge.a = "one"; })
+    ({ _module.args.canMerge.b = "two"; })
+    ({ canMerge, ... }: {
+      options.result = lib.mkOption {
+        default = ds (lib.attrValues canMerge);
+      };
+    })
+  ];
+}
