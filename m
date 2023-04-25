From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] try
Date: Tue, 25 Apr 2023 13:35:20 +0000
Message-ID: <228139.patch.74b8ace709b2@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139/commits/74b8ace709b29f4716967ef80aeacaaacf63b840
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't work

`pkgsCross.aarch64-multiplatform.flashfocus`

```
> /nix/store/lxmqqrafnjnjkdplvsk2yy6fx5f5g00z-python3.12-build-1.2.1/bin/.pyproject-build-wrapped: /nix/store/lxmqqrafnjnjkdplvsk2yy6fx5f5g00z-python3.12-build-1.2.1/bin/pyproject-build: line 3: syntax error near unexpected token `lambda'
       > /nix/store/lxmqqrafnjnjkdplvsk2yy6fx5f5g00z-python3.12-build-1.2.1/bin/.pyproject-build-wrapped: /nix/store/lxmqqrafnjnjkdplvsk2yy6fx5f5g00z-python3.12-build-1.2.1/bin/pyproject-build: line 3: `import sys;import site;import functools;sys.argv[0] = '/nix/store/lxmqqrafnjnjkdplvsk2yy6fx5f5g00z-python3.12-build-1.2.1/bin/pyproject-build';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/lxmqqrafnjnjkdplvsk2yy6fx5f5g00z-python3.12-build-1.2.1/lib/python3.12/site-packages','/nix/store/gmldyqksmb8m3q55r89plzl69i2hpn1z-python3.12-packaging-24.1/lib/python3.12/site-packages','/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/python3.12/site-packages','/nix/store/85r0faqh44wfff7250qxad4iif2kng05-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages'], site._init_pathinfo());'
       For full logs, run 'nix log /nix/store/dcygh555yx6sqzqrlnnd0xdq1bflycsk-python3.12-setuptools-72.1.0.drv'.
error: builder for '/nix/store/4mzla40czanjwsg3swqgviyzc342j1mq-python3.12-typing-extensions-4.12.2.drv' failed with exit code 2;
```
---
 .../python/mk-python-derivation.nix           |  4 ++--
 .../interpreters/python/wrap-python.nix       | 24 ++++++++++++++++---
 pkgs/misc/flashfocus/default.nix              |  4 ++++
 3 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 0088900a5477..35a86a43fcfe 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -26,7 +26,7 @@
 , eggUnpackHook
 , eggBuildHook
 , eggInstallHook
-}:
+}@things:
 
 let
   inherit (builtins) unsafeGetAttrPos;
@@ -324,7 +324,7 @@ let
 
     outputs = outputs ++ optional withDistOutput "dist";
 
-    inherit passthru;
+    passthru = { inherit things; } // passthru;
 
     meta = {
       # default to python's platforms
diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
index d938eedcb487..6bffd67c3214 100644
--- a/pkgs/development/interpreters/python/wrap-python.nix
+++ b/pkgs/development/interpreters/python/wrap-python.nix
@@ -1,15 +1,33 @@
 { lib
 , python
 , makePythonHook
-, makeWrapper }:
+, makeWrapper
+, stdenv
+, targetPackages
+}:
 
 makePythonHook {
       name = "wrap-python-hook";
       propagatedBuildInputs = [ makeWrapper ];
       substitutions.sitePackages = python.sitePackages;
       substitutions.executable = python.interpreter;
-      substitutions.python = python.pythonOnBuildForHost;
-      substitutions.pythonHost = python.__spliced.hostHost or python;
+      substitutions.python = python;
+      #substitutions.pythonHost =
+      #if ((targetPackages.stdenv.buildPlatform != targetPackages.stdenv.targetPlatform) && (targetPackages.stdenv.hostPlatform == targetPackages.stdenv.targetPlatform))
+      #  then python.__spliced.hostHost
+      #else if (stdenv.buildPlatform != (stdenv.hostPlatform == stdenv.targetPlatform))
+      #  then python
+      #else if (stdenv.hostPlatform != stdenv.targetPlatform)
+      #  then python.__spliced.hostHost
+      #else throw "don't reach";
+      substitutions.pythonHost =
+      if ((targetPackages.stdenv.buildPlatform != targetPackages.stdenv.targetPlatform) && (targetPackages.stdenv.hostPlatform == targetPackages.stdenv.targetPlatform))
+        then python.__spliced.hostHost
+      else python;
+      passthru = {
+        python1 = python;
+        targetstdenv = targetPackages.stdenv;
+      };
       substitutions.magicalSedExpression = let
         # Looks weird? Of course, it's between single quoted shell strings.
         # NOTE: Order DOES matter here, so single character quotes need to be
diff --git a/pkgs/misc/flashfocus/default.nix b/pkgs/misc/flashfocus/default.nix
index 8c7fb067f1ab..3905d8a6d2bf 100644
--- a/pkgs/misc/flashfocus/default.nix
+++ b/pkgs/misc/flashfocus/default.nix
@@ -38,6 +38,10 @@ python3Packages.buildPythonApplication rec {
   # Tests require access to a X session
   doCheck = false;
 
+  preFixup = ''
+    set -x
+  '';
+
   pythonImportsCheck = [ "flashfocus" ];
 
   passthru.updateScript = nix-update-script { };
