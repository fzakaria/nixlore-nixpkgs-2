From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/37] buildPythonPackage: warn if propagatedBuildInputs is used
Date: Tue, 03 Nov 2020 11:05:35 +0000
Message-ID: <102613.patch.2bd1f6f5b013@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/2bd1f6f5b013c4e41694463b0177d0bfb11611d3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that Python packages should use `requiredPythonModules` instead of
`propagatedBuildInputs`, we could actually check it during evaluation time.

This commit adds a warning in case Python modules are propagated. Now, in
principle it is fine to propagate modules, but there is not really any
good reason for it.

Note application propagation is not affected by this because in that case
`drv.pythonModule` is `false` or missing.
---
 .../python/mk-python-derivation.nix           | 34 +++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 631aadc1a406..a886aa64d0d7 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -105,13 +105,41 @@ else
 let
   inherit (python) stdenv;
 
-  requiredPythonModules_ = computeRequiredPythonModules requiredPythonModules;
+  name_ = namePrefix + name;
+
+  # We've converted from `propagatedBuildInputs` to `requiredPythonModules`.
+  # This will cause packages that did not convert to fail at run-time.
+  # Here we warn in case Python modules are being propagated.
+  # Propagating Python modules is in principle fine, it is however unlikely one
+  # would actually want to do that.
+  # This is to be released in nixos-21.03 and should thus be removed in nixos-21.09.
+  partitionedPropagatedInputs = lib.lists.partition (x: lib.hasAttr "pythonModule" x) propagatedBuildInputs;
+  propagatedPythonInputs = if lib.length partitionedPropagatedInputs.right > 0
+    then
+      lib.warn ''
+        ${name}: Using `propagatedBuildInputs` for Python modules has been deprecated, please use `requiredPythonModules` instead.
+        
+        Your code may need to look like:
+
+          requiredPythonModules = [ ${lib.concatMapStringsSep " " (drv: drv.pname or drv.name) partitionedPropagatedInputs.right} ];
+
+          propagatedBuildInputs = [ ${lib.concatMapStringsSep " " (drv: drv.pname or drv.name) partitionedPropagatedInputs.wrong} ];
+
+        Note the exact attribute names may be incorrect. Not resolving this issue may result in incorrect wrappers.
+
+        For more information, see https://github.com/NixOS/nixpkgs/pull/102613.
+      '' partitionedPropagatedInputs.right
+    else
+      [ ];
+  propagatedDerivationInputs = partitionedPropagatedInputs.wrong;
+
+  requiredPythonModules_ = computeRequiredPythonModules (requiredPythonModules ++ propagatedPythonInputs);
 
   self = toPythonModule (stdenv.mkDerivation ((builtins.removeAttrs attrs [
     "disabled" "checkPhase" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "format" "requiredPythonModules"
   ]) // {
 
-    name = namePrefix + name;
+    name = name_;   
 
     nativeBuildInputs = [
       python
@@ -157,7 +185,7 @@ let
     # Probably the solution is to keep using propagation in case packages,
     # and convert `buildPythonApplication` to first build the package, and then an environment
     # using `python.buildEnv` https://github.com/NixOS/nixpkgs/pull/16672.
-    propagatedBuildInputs = propagatedBuildInputs ++ requiredPythonModules_;
+    propagatedBuildInputs = propagatedDerivationInputs ++ requiredPythonModules_;
 
     # requiredPythonModules is also set
     requiredPythonModules = requiredPythonModules_;
