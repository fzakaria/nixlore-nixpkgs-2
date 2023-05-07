From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.modules.importApply: Edit doc
Date: Sun, 07 May 2023 22:41:25 +0000
Message-ID: <230588.patch.df67f1ff7993@nixpkgs.nixlore.dev>
In-Reply-To: <230588@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588/commits/df67f1ff7993b49c7c8a904697723431965e67ac
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally improve the quality. Notes:

- Not rendered to the manual yet, so probably the syntax could be
  improved, but I have no way to test this now.

- The docs use `arg` vs `staticArg` in the code. This is intentional,
  because the doc is pretty clear about the role of `arg` whereas
  the code exists in a context where ambiguities are more harmful.
---
 lib/modules.nix | 46 ++++++++++++++++++++++++++++------------------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 064312a07f5d..ef0be5b27aaf 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1366,27 +1366,37 @@ let
       ]);
     };
 
-  /*
-    Imports a nix file much like the module system would, but also pass extra
-    arguments.
+  /**
+    `importApply file arg :: Path -> a -> Module`,  where `import file :: a -> Module`
+
+    `importApply` imports a Nix expression file much like the module system would,
+    after passing an extra positional argument to the function in the file.
+
+    This function should be used when declaring a module in a file that refers to
+    values from a different scope, such as that in a flake.
+
+    It solves the problems of alternative solutions:
 
-    This solves the problem of being unable to pass a value from the lexical
-    scope to a single module. This occurs when you return a module from a rich
-    scope, such as that of a flake.
+    - While `importApply file arg` is _mostly_ equivalent to
+      `import file arg`, the latter returns a module without a location,
+      as `import` only returns the contained expression. This leads to worse
+      error messages.
 
-    While you could do `import <file> { ... }` yourself, the result
-    is not as good, because `import` is unaware and does not return the location.
-    `importApply` does keep this location, so that it can be used in error
-    messages.
+    - Using `specialArgs` to provide arguments to all modules. This effectively
+      creates an incomplete module, and requires the user of the module to
+      manually pass the `specialArgs` to the configuration, which is error-prone,
+      verbose, and unnecessary.
 
-    The nix file must contain a function that returns a module. A module may
-    itself be a function. See the example below.
+    The nix file must contain a function that returns a module.
+    A module may itself be a function, so the file is often a function with two
+    positional arguments instead of one. See the example below.
 
     This function does not add support for deduplication and `disabledModules`,
-    although that could be achieved by wrapping the returned module. The reason
-    for this is that second argument of `importApply` may not be the same for
-    different invocations of `importApply`. Hence, the file name may not be a
-    key.
+    although that could be achieved by wrapping the returned module and setting
+    the `_key` module attribute.
+    The reason for this omission is that the file path is not guaranteed to be
+    a unique identifier for the module, as two instances of the module may
+    reference different `arg`s in their closures.
 
     Example
 
@@ -1405,8 +1415,8 @@ let
 
   */
   importApply =
-    modulePath: staticArgs:
-      lib.setDefaultModuleLocation modulePath (import modulePath staticArgs);
+    modulePath: staticArg:
+      lib.setDefaultModuleLocation modulePath (import modulePath staticArg);
 
   /* Use this function to import a JSON file as NixOS configuration.
 
