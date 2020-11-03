From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/37] fixup get rid of propagation altogether
Date: Tue, 03 Nov 2020 11:05:43 +0000
Message-ID: <102613.patch.7ddbdffd5985@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/7ddbdffd5985e61b8ca56202bff7c44963a49a50
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/default.nix           |  2 +-
 .../python/mk-python-derivation.nix           | 22 ++++++++++++++++---
 pkgs/top-level/python-packages.nix            |  4 +++-
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index c27a89d549c2..a7d30d020de5 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -18,7 +18,7 @@ with pkgs;
     , self
     }: let
       pythonPackages = callPackage ../../../top-level/python-packages.nix {
-        python = self;
+        python_ = self;
         overrides = packageOverrides;
       };
     in rec {
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index f9857065c666..32597f604925 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -113,6 +113,8 @@ let
   # Propagating Python modules is in principle fine, it is however unlikely one
   # would actually want to do that.
   # This is to be released in nixos-21.03 and should thus be removed in nixos-21.09.
+  drvName = drv: drv.pname or (builtins.parseDrvName drv.name).name;
+
   partitionedPropagatedInputs = lib.lists.partition (x: lib.hasAttr "pythonModule" x) (lib.filter (x: x != null) propagatedBuildInputs);
   propagatedPythonInputs = if lib.length partitionedPropagatedInputs.right > 0
     then
@@ -121,9 +123,9 @@ let
         
         Your code may need to look like:
 
-          requiredPythonModules = [ ${lib.concatMapStringsSep " " (drv: drv.pname or drv.name) partitionedPropagatedInputs.right} ];
+          requiredPythonModules = [ ${lib.concatMapStringsSep " " drvName partitionedPropagatedInputs.right} ];
 
-          propagatedBuildInputs = [ ${lib.concatMapStringsSep " " (drv: drv.pname or drv.name) partitionedPropagatedInputs.wrong} ];
+          propagatedBuildInputs = [ ${lib.concatMapStringsSep " " drvName partitionedPropagatedInputs.wrong} ];
 
         Note the exact attribute names may be incorrect. Not resolving this issue may result in incorrect wrappers.
 
@@ -133,7 +135,21 @@ let
       [ ];
   propagatedDerivationInputs = partitionedPropagatedInputs.wrong;
 
-  requiredPythonModules_ = computeRequiredPythonModules (requiredPythonModules ++ propagatedPythonInputs);
+  # Warn in case a non-Python dependency is in `requiredPythonModules`.
+  # Such warning could be moved into the function `computeRequiredPythonModules`, however, there is no way then to indicate
+  # where the trace is generated.
+  partitionedRequiredPythonModules = lib.lists.partition (x: lib.hasAttr "pythonModule" x) (lib.filter (x: x != null) requiredPythonModules);
+  requiredPythonModulesChecked =  if lib.length partitionedRequiredPythonModules.wrong > 0
+    then let
+      list = ''[ ${lib.concatMapStringsSep " " drvName partitionedRequiredPythonModules.wrong} ]'';
+      in lib.warn ''
+        ${name}: Non-Python packages are in `requiredPythonModules`: ${list}
+        These are likely meant to be in `buildInputs`. If their executables need to be included in wrappers, set `makeWrapperArgs=["--prefix PATH : ''${lib.makeBinPath ${list} }";`.
+      '' partitionedRequiredPythonModules.right
+    else
+      partitionedRequiredPythonModules.right;
+
+  requiredPythonModules_ = computeRequiredPythonModules (requiredPythonModulesChecked ++ propagatedPythonInputs);
 
   self = toPythonModule (stdenv.mkDerivation ((builtins.removeAttrs attrs [
     "disabled" "checkPhase" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "format" "requiredPythonModules"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02062b1a7c11..94b13aae0a3a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8,7 +8,7 @@
 
 { pkgs
 , stdenv
-, python
+, python_
 , overrides ? (self: super: {})
 }:
 
@@ -18,6 +18,8 @@ let
   packages = ( self:
 
 let
+  python = toPythonModule python_;
+
   inherit (python.passthru) isPy27 isPy35 isPy36 isPy37 isPy38 isPy39 isPy3k isPyPy pythonAtLeast pythonOlder;
 
   callPackage = pkgs.newScope self;
