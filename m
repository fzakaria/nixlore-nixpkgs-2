From: "Vladimir Kryachko" <vkryachko@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't require ellipsis in NixOS module definitions.
Date: Sat, 09 Sep 2023 09:55:36 +0000
Message-ID: <254212.patch.0af259181e35@nixpkgs.nixlore.dev>
In-Reply-To: <254212@nixpkgs.nixlore.dev>
References: <254212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254212/commits/0af259181e3536c9a8f157478e52f489a9c549b6
X-GitHub-Login: vkryachko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having used `callPackage` a bit, it seems a bit odd and inconsistent that modules
require `...` in their signatures as opposed to figuring out the
signature and passing only what's requested, like `callPackage` does.

Now I don't know if there is an actual reason for why it is important
for modules to require `...`, but I could not find any and upon a brief
chat with @infinisil, it seemed like there might not be a reason. So if
you know of a reason, please let me know.

Worth noting that, as currently implemented, it's is a breaking change,
namely modules that use at-pattern arg capture don't work (`{ ...
}@args`, args used to contain all available module args, but is now
empty, see newly added failing test for details). I don't have any data
on how common it is to write modules with at-pattern capturing, so would
like to get some guidance on how important it is to preserve this
behavior.

It's possible to make it a non-breaking change by detecting `...` and/or `@args`
with something like #194992 or rather with a new builtin like
was proposed in #7317, and passing all available arguments if detected.

Would like to get your thoughts on the idea to see if there are any
strong objections to pursuing this further.
---
 lib/modules.nix                              | 3 ++-
 lib/tests/modules.sh                         | 3 +++
 lib/tests/modules/module-with-at-pattern.nix | 5 +++++
 lib/tests/modules/no-ellipsis-module.nix     | 5 +++++
 4 files changed, 15 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/module-with-at-pattern.nix
 create mode 100644 lib/tests/modules/no-ellipsis-module.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 5c2fb48868c1..eaef9c55cb2f 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -13,6 +13,7 @@ let
     elem
     filter
     foldl'
+    functionArgs
     getAttrFromPath
     head
     id
@@ -510,7 +511,7 @@ let
       # context on the explicit arguments of "args" too. This update
       # operator is used to make the "args@{ ... }: with args.lib;" notation
       # works.
-    in f (args // extraArgs);
+    in f (builtins.intersectAttrs (functionArgs f) (args // extraArgs));
 
   /* Merge a list of modules.  This will recurse over the option
      declarations in all modules, combining them into a single set.
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 2c5e4cdbcec1..f6f8223d9534 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -433,6 +433,9 @@ checkConfigError 'Could not load a value as a module, because it is of type "fla
 checkConfigOutput '^true$' "$@" config.enable ./declare-enable.nix ./define-enable-with-top-level-mkIf.nix
 checkConfigError 'Could not load a value as a module, because it is of type "configuration", in file .*/import-configuration.nix.*please only import the modules that make up the configuration.*' config ./import-configuration.nix
 
+checkConfigOutput '"foo"' config.foo ./no-ellipsis-module.nix
+checkConfigOutput '"foo"' config.foo ./module-with-at-pattern.nix
+
 # doRename works when `warnings` does not exist.
 checkConfigOutput '^1234$' config.c.d.e ./doRename-basic.nix
 # doRename adds a warning.
diff --git a/lib/tests/modules/module-with-at-pattern.nix b/lib/tests/modules/module-with-at-pattern.nix
new file mode 100644
index 000000000000..48e49e159ffb
--- /dev/null
+++ b/lib/tests/modules/module-with-at-pattern.nix
@@ -0,0 +1,5 @@
+# this no longer works since functionArgs is blind to both `...` and `@`-patterns
+{ ... }@inputs: {
+  options.foo = inputs.lib.mkOption { type = inputs.lib.types.str; };
+  config.foo = "foo";
+}
diff --git a/lib/tests/modules/no-ellipsis-module.nix b/lib/tests/modules/no-ellipsis-module.nix
new file mode 100644
index 000000000000..9c2d59f92f04
--- /dev/null
+++ b/lib/tests/modules/no-ellipsis-module.nix
@@ -0,0 +1,5 @@
+# the module can now request only what it needs without a `...`.
+{ lib }: {
+  options.foo = lib.mkOption { type = lib.types.str; };
+  config.foo = "foo";
+}
