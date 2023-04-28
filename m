From: "Jean-Paul Calderone" <exarkun@twistedmatrix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.hasPythonModule: Deprecate calling with non-derivation
Date: Fri, 28 Apr 2023 20:49:52 +0000
Message-ID: <228791.patch.3fa3355f3cfa@nixpkgs.nixlore.dev>
In-Reply-To: <228791@nixpkgs.nixlore.dev>
References: <228791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228791/commits/3fa3355f3cfafa7488dd4bd1525be289d4f8d267
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a warning when hasPythonModule is called with a value that is not a
derivation.

This happens if the `buildEnv.override { extraLibs = [ ... ]; }` list includes
non-derivations, such as nested lists (and so also affects any callers of
this, like `python.withPackages`).

This provides a warning about an easy mistake to make, where a list of Python
module derivations is nested inside the top-level list.  This case currently
passes silently and just doesn't add any of the nested derivations to the
environment.
---
 .../interpreters/python/python-packages-base.nix    | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 0899ad18e967..e8ea6a84d497 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -47,9 +47,20 @@ let
   buildSetupcfg = import ../../../build-support/build-setupcfg lib self;
 
   # Check whether a derivation provides a Python module.
-  hasPythonModule = drv: drv?pythonModule && drv.pythonModule == python;
+  # hasPythonModule :: derivation -> bool
+  hasPythonModule = drv:
+    let
+      isDrv = lib.isDerivation drv;
+      result = drv?pythonModule && drv.pythonModule == python;
+    in
+      lib.warnIfNot
+        isDrv
+        "Calling hasPythonModule with a ${builtins.typeOf drv} instead of a deprecation is deprecated"
+        result;
 
   # Get list of required Python modules given a list of derivations.
+  #
+  # requiredPythonModules :: [ derivation ] -> [ derivation ]
   requiredPythonModules = drvs: let
     modules = lib.filter hasPythonModule drvs;
   in lib.unique ([python] ++ modules ++ lib.concatLists (lib.catAttrs "requiredPythonModules" modules));
