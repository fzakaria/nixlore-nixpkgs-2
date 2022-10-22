From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/modules: Add prepareImport
Date: Sat, 22 Oct 2022 12:20:43 +0000
Message-ID: <197215.patch.d9d47d2571d2@nixpkgs.nixlore.dev>
In-Reply-To: <197215@nixpkgs.nixlore.dev>
References: <197215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197215/commits/d9d47d2571d24a83b06178dcf6fe93443a28d503
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                     | 13 ++++++++++---
 lib/tests/modules.sh                |  4 ++++
 lib/tests/modules/prepareImport.nix | 24 ++++++++++++++++++++++++
 3 files changed, 38 insertions(+), 3 deletions(-)
 create mode 100644 lib/tests/modules/prepareImport.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index a7fbec93a2f5..26c36dd1318f 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -105,6 +105,12 @@ rec {
                   # when resolving module structure (like in imports). For everything else,
                   # there's _module.args. If specialArgs.modulesPath is defined it will be
                   # used as the base path for disabledModules.
+                  #
+                  # specialArgs.prepareImport: A function that preprocess the raw `imports`.
+                  # This can be used to pick out the default module in flake.
+                  # The argument can be of any type. The return value must
+                  # be a valid imports item. It should not ignore any imports,
+                  # so that imports preparation is a convenience, not a liability.
                   specialArgs ? {}
                 , # This would be remove in the future, Prefer _module.args option instead.
                   args ? {}
@@ -251,6 +257,7 @@ rec {
 
       merged =
         let collected = collectModules
+          (specialArgs.prepareImport or (x: x))
           (specialArgs.modulesPath or "")
           (regularModules ++ [ internalModule ])
           ({ inherit lib options config specialArgs; } // specialArgs);
@@ -337,7 +344,7 @@ rec {
   #
   # Collects all modules recursively through `import` statements, filtering out
   # all modules in disabledModules.
-  collectModules = let
+  collectModules = prepareImport: let
 
       # Like unifyModuleSyntax, but also imports paths and calls functions if necessary
       loadModule = args: fallbackFile: fallbackKey: m:
@@ -382,7 +389,7 @@ rec {
         in parentFile: parentKey: initialModules: args: collectResults (imap1 (n: x:
           let
             module = loadModule args parentFile "${parentKey}:anon-${toString n}" x;
-            collectedImports = collectStructuredModules module._file module.key module.imports args;
+            collectedImports = collectStructuredModules module._file module.key (map prepareImport module.imports) args;
           in {
             key = module.key;
             module = module;
@@ -407,7 +414,7 @@ rec {
         });
 
     in modulesPath: initialModules: args:
-      filterModules modulesPath (collectStructuredModules unknownModule "" initialModules args);
+      filterModules modulesPath (collectStructuredModules unknownModule "" (map prepareImport initialModules) args);
 
   /* Wrap a module with a default location for reporting errors. */
   setDefaultModuleLocation = file: m:
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 2be9b5835090..1e0fa9485724 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -348,6 +348,10 @@ checkConfigOutput 'ok' config.freeformItems.foo.bar ./adhoc-freeformType-survive
 # because of an `extendModules` bug, issue 168767.
 checkConfigOutput '^1$' config.sub.specialisation.value ./extendModules-168767-imports.nix
 
+# specialArgs.prepareImport
+checkConfigOutput 'ok' config.result ./prepareImport.nix
+
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/prepareImport.nix b/lib/tests/modules/prepareImport.nix
new file mode 100644
index 000000000000..235e47e5f413
--- /dev/null
+++ b/lib/tests/modules/prepareImport.nix
@@ -0,0 +1,24 @@
+{ config, lib, ... }: {
+  options.result = lib.mkOption { };
+  config.result = (lib.evalModules {
+    specialArgs.prepareImport = x: x.testModules.default or x;
+    modules = [
+      {
+        testModules.default = {
+          config = {
+            v = "ok";
+          };
+        };
+      }
+      {
+        imports = [
+          {
+            testModules.default = {
+              options.v = lib.mkOption { };
+            };
+          }
+        ];
+      }
+    ];
+  }).config.v;
+}
