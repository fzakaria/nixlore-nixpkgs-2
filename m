From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: buildPythonPackage: perform tests in separate derivation
Date: Sat, 13 Jun 2020 14:44:51 +0000
Message-ID: <90240.patch.19d6066e8ed5@nixpkgs.nixlore.dev>
In-Reply-To: <90240@nixpkgs.nixlore.dev>
References: <90240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90240/commits/19d6066e8ed579e0e86f1251957b60f2fe5e0729
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiment to see what is needed to perform tests in a separate
derivation.

    $ nix-build -A python3.pkgs.pytest.tests.installation

Ideally, I would like a Python build to consist of the following three
builds:
1) build wheel
2) install wheel
3) test installation
where 3) is optional.

Going there we should probably change the interface significantly,
specifically, we should nomenclature for inputs common to Python users.
All the check related attributes are probably best put in an attribute
set as well, but again, that is a big change in interface.
---
 .../python/mk-python-derivation.nix           | 47 ++++++++++++++-----
 .../python-modules/pytest/default.nix         |  2 +-
 2 files changed, 35 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 22938a455852..8a869b9a449b 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -145,16 +145,10 @@ let
 
   LANG = "${if python.stdenv.isDarwin then "en_US" else "C"}.UTF-8";
 
-  # Python packages don't have a checkPhase, only an installCheckPhase
   doCheck = false;
-  doInstallCheck = attrs.doCheck or true;
-  installCheckInputs = [
-  ] ++ lib.optionals (format == "setuptools") [
-    # Longer-term we should get rid of this and require
-    # users of this function to set the `installCheckPhase` or
-    # pass in a hook that sets it.
-    setuptoolsCheckHook
-  ] ++ checkInputs;
+  doInstallCheck = false;
+  checkPhase = ":";
+  installCheckPhase = ":";
 
   postFixup = lib.optionalString (!dontWrapPythonPrograms) ''
     wrapPythonPrograms
@@ -163,15 +157,42 @@ let
   # Python packages built through cross-compilation are always for the host platform.
   disallowedReferences = lib.optionals (python.stdenv.hostPlatform != python.stdenv.buildPlatform) [ python.pythonForBuild ];
 
+  passthru = passthru // {
+    tests.installation = stdenv.mkDerivation {
+      name = "testing-${self.name}";
+      inherit (self) LANG strictDeps src;
+      preUnpack = self.preUnpack or "";
+      postUnpack = self.postUnpack or "";
+      sourceRoot = self.sourceRoot or "";
+
+      installCheckPhase = attrs.checkPhase or ":";
+
+      nativeBuildInputs = [
+        self
+      ] ++ lib.optionals (format == "setuptools") [
+        # Longer-term we should get rid of this and require
+        # users of this function to set the `installCheckPhase` or
+        # pass in a hook that sets it.
+        #setuptoolsCheckHook
+      ] ++ checkInputs ++ propagatedBuildInputs;
+
+      doCheck = false;
+      doInstallCheck = attrs.doCheck or true;
+
+      dontBuild = true;
+      dontFixup = true;
+
+      installPhase = ''
+        ln -s ${self} $out
+      '';
+    };
+  };
+
   meta = {
     # default to python's platforms
     platforms = python.meta.platforms;
     isBuildPythonPackage = python.meta.platforms;
   } // meta;
-} // lib.optionalAttrs (attrs?checkPhase) {
-  # If given use the specified checkPhase, otherwise use the setup hook.
-  # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
-  installCheckPhase = attrs.checkPhase;
 }));
 
 passthru.updateScript = let
diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
index 9e0cd88cf0a4..64dcc37b5b3c 100644
--- a/pkgs/development/python-modules/pytest/default.nix
+++ b/pkgs/development/python-modules/pytest/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   # Ignored file https://github.com/pytest-dev/pytest/pull/5605#issuecomment-522243929
   checkPhase = ''
     runHook preCheck
-    $out/bin/py.test -x testing/ -k "not test_collect_pyargs_with_testpaths" --ignore=testing/test_junitxml.py
+    py.test -x testing/ -k "not test_collect_pyargs_with_testpaths" --ignore=testing/test_junitxml.py
     runHook postCheck
   '';
 
