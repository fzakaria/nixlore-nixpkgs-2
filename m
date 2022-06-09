From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/modules: Make extensionOffset handling internal to extendModules
Date: Thu, 09 Jun 2022 19:40:55 +0000
Message-ID: <177080.patch.a585d06dc42b@nixpkgs.nixlore.dev>
In-Reply-To: <177080@nixpkgs.nixlore.dev>
References: <177080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177080/commits/a585d06dc42b1a0a723665384bd36f31365a7ba7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

evalModules / extendModules has enough information to perform the
numbering by itself, making extendModules safe and simplifying
submoduleWith.

The `extensionOffset` was supposed to be an implementation detail
of `evalModules`/`extendModules` all along.

Zooming out a bit, the number of `+` operations should match the
number of `extendModules` calls, which can be more than the number
of `submoduleWith` calls, which is less related to the problem being
solved by `extensionOffset`, as it can defer that responsibility
to `extendModules`.
---
 lib/modules.nix | 7 +++----
 lib/types.nix   | 1 -
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 0bbf9d43c575..ffc1f58f6f53 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -114,8 +114,8 @@ rec {
                 , # This would be remove in the future, Prefer _module.check option instead.
                   check ? true
                   # Internal variable to avoid `_key` collisions regardless
-                  # of `extendModules`. Used in `submoduleWith`.
-                  # Test case: lib/tests/modules, "168767"
+                  # of `extendModules`.
+                  # Test case: lib/tests/modules, "168767", "matrix.nix"
                 , extensionOffset ? 0
                 }:
     let
@@ -345,13 +345,12 @@ rec {
         modules ? [],
         specialArgs ? {},
         prefix ? [],
-        extensionOffset ? length modules,
         }:
           evalModules (evalModulesArgs // {
             modules = regularModules ++ modules;
             specialArgs = evalModulesArgs.specialArgs or {} // specialArgs;
             prefix = extendArgs.prefix or evalModulesArgs.prefix;
-            inherit extensionOffset;
+            extensionOffset = extensionOffset + length modules;
           });
 
       type = lib.types.submoduleWith {
diff --git a/lib/types.nix b/lib/types.nix
index 2590d3e8710b..48693e2ea741 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -627,7 +627,6 @@ rec {
           (base.extendModules {
             modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
             prefix = loc;
-            extensionOffset = extensionOffset + length defs;
           }).config;
         emptyValue = { value = {}; };
         getSubOptions = prefix: (base.extendModules
