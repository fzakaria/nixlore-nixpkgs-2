From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.callPackageWith: Enforce that default arguments aren't overridden
Date: Fri, 23 Jul 2021 20:29:49 +0000
Message-ID: <131271.patch.b229fbc67701@nixpkgs.nixlore.dev>
In-Reply-To: <131271@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271/commits/b229fbc6770128607717acbb53617c557d9dd993
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enforces the changes made in the parent commit: Package expressions
that use an argument with a default like `attr ? null` will now throw
an error when the `attr` attribute exists in nixpkgs, since it would
override the default.

This ensures that all defaults in package arguments are actually applied
and not unknowingly overridden by an attribute.
---
 lib/customisation.nix | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c17cb0d0f8e5..4492f5dd1dfc 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -117,7 +117,30 @@ rec {
   callPackageWith = autoArgs: fn: args:
     let
       f = if lib.isFunction fn then fn else import fn;
-      auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
+      funArgs = lib.functionArgs f;
+      auto = lib.mapAttrs (name: value:
+        if funArgs.${name}
+        then
+          # These definitions are nested under this conditional so that no
+          # thunks are allocated if no warning/error is thrown
+          let
+            file = if builtins.pathExists (fn + "/default.nix") then fn + "/default.nix" else fn;
+            location = if lib.isFunction fn then "a function (run with `--show-trace` to get hints as to which one)" else toString file;
+            message =
+              "In ${location}, the argument \"${name}\" has a default value (`${name} ? <default>`) which is not allowed "
+              + "because the attribute \"${name}\" exists in the call scope, therefore overriding the default value. "
+              + "If \"${name}\" should be a package configuration, changeable via `.override { ${name} = <value>; }`, "
+              + "rename the argument to something that doesn't already exist. "
+              + "If \"${name}\" should be optional dependency (commonly done with `${name} ? null`), remove the default value "
+              + "and use an argument like `enableFeature ? true` to decide when to include \"${name}\" as a dependency.";
+          in
+          # We can't know the location of direct functions from within this
+          # call. Because this is very rare, we allow ourselves to throw an error,
+          # so that the backtrace can be used to figure out the location of it
+          if lib.isFunction fn then throw message
+          else lib.warn message value
+        else value
+      ) (builtins.intersectAttrs funArgs autoArgs);
     in makeOverridable f (auto // args);
 
 
