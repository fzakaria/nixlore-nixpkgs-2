From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages: hook deps to next offset
Date: Tue, 25 Apr 2023 13:35:18 +0000
Message-ID: <228139.patch.9bd2b9eb2ff7@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139/commits/9bd2b9eb2ff7efeb30175230e5e0a10e2481b522
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes

```
python3.12-packaging> /nix/store/wk4c4cjrrssz3vrq3pxh04wmzd3d93y6-python-runtime-deps-check-hook.sh/nix-support/setup-hook: line 11: /nix/store/vc4xlrlswjpwfjcd1f018ykpdd3rla8i-python3-aarch64-unknown-linux-gnu-3.12.5/bin/python3.12: cannot execute binary file: Exec format error
```

`.override` discards splicing
---
 pkgs/development/interpreters/python/hooks/default.nix | 10 +++++-----
 .../interpreters/python/mk-python-derivation.nix       |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index eed2ca01f3cd..f6e20973437c 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -3,7 +3,7 @@ self: dontUse: with self;
 let
   inherit (python) pythonOnBuildForHost;
   inherit (pkgs) runCommand;
-  pythonInterpreter = pythonOnBuildForHost.interpreter;
+  pythonInterpreter = python.interpreter;
   pythonSitePackages = python.sitePackages;
   pythonCheckInterpreter = python.interpreter;
   setuppy = ../run_setup.py;
@@ -74,7 +74,7 @@ in {
         inherit pythonOnBuildForHost;
       };
     } ./pypa-build-hook.sh) {
-      inherit (pythonOnBuildForHost.pkgs) build;
+      inherit build;
     };
 
   pipInstallHook = callPackage ({ makePythonHook, pip }:
@@ -94,7 +94,7 @@ in {
         inherit pythonInterpreter pythonSitePackages;
       };
     } ./pypa-install-hook.sh) {
-      inherit (pythonOnBuildForHost.pkgs) installer;
+      inherit installer;
     };
 
   pytestCheckHook = callPackage ({ makePythonHook, pytest }:
@@ -242,9 +242,9 @@ in {
   sphinxHook = callPackage ({ makePythonHook, installShellFiles }:
     makePythonHook {
       name = "python${python.pythonVersion}-sphinx-hook";
-      propagatedBuildInputs = [ pythonOnBuildForHost.pkgs.sphinx installShellFiles ];
+      propagatedBuildInputs = [ sphinx installShellFiles ];
       substitutions = {
-        sphinxBuild = "${pythonOnBuildForHost.pkgs.sphinx}/bin/sphinx-build";
+        sphinxBuild = "${sphinx}/bin/sphinx-build";
       };
     } ./sphinx-hook.sh) {};
 }
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index d75fea0eaef1..0088900a5477 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -262,7 +262,7 @@ let
       setuptoolsBuildHook
     ] ++ optionals (format' == "pyproject") [(
       if isBootstrapPackage then
-        pypaBuildHook.override {
+        python.pythonOnBuildForHost.pkgs.pypaBuildHook.override {
           inherit (python.pythonOnBuildForHost.pkgs.bootstrap) build;
           wheel = null;
         }
@@ -270,7 +270,7 @@ let
         pypaBuildHook
     ) (
       if isBootstrapPackage then
-        pythonRuntimeDepsCheckHook.override {
+        python.pythonOnBuildForHost.pkgs.pythonRuntimeDepsCheckHook.override {
           inherit (python.pythonOnBuildForHost.pkgs.bootstrap) packaging;
         }
       else
@@ -281,7 +281,7 @@ let
       eggUnpackHook eggBuildHook eggInstallHook
     ] ++ optionals (format' != "other") [(
       if isBootstrapInstallPackage then
-        pypaInstallHook.override {
+        python.pythonOnBuildForHost.pkgs.pypaInstallHook.override {
           inherit (python.pythonOnBuildForHost.pkgs.bootstrap) installer;
         }
       else
