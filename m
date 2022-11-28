From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nbstripout: 0.6.0 -> 0.6.1
Date: Mon, 28 Nov 2022 00:31:58 +0000
Message-ID: <203378.patch.772f26e03db9@nixpkgs.nixlore.dev>
In-Reply-To: <203378@nixpkgs.nixlore.dev>
References: <203378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203378/commits/772f26e03db9dab231dc24b8cfdba7b62c9adf17
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/nbstripout/default.nix | 44 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/version-management/nbstripout/default.nix b/pkgs/applications/version-management/nbstripout/default.nix
index 77540deb909f..a201ce6ddbb4 100644
--- a/pkgs/applications/version-management/nbstripout/default.nix
+++ b/pkgs/applications/version-management/nbstripout/default.nix
@@ -1,20 +1,17 @@
-{lib, python, git, mercurial, coreutils}:
+{ lib
+, python3
+, coreutils
+, git
+, mercurial
+}:
 
-with python.pkgs;
-buildPythonApplication rec {
-  version = "0.6.0";
+python3.pkgs.buildPythonApplication rec {
+  version = "0.6.1";
   pname = "nbstripout";
 
-  # Mercurial should be added as a build input but because it's a Python
-  # application, it would mess up the Python environment. Thus, don't add it
-  # here, instead add it to PATH when running unit tests
-  checkInputs = [ pytest pytest-flake8 git ];
-  nativeBuildInputs = [ pytest-runner ];
-  propagatedBuildInputs = [ ipython nbformat ];
-
-  src = fetchPypi {
+  src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-TWxDAhVqskaMyOcgLvKPNN2RhFFOIeRDQLzShpaMgss=";
+    hash = "sha256-kGW83RSIs4bk88CB/8HUj0UTovjYv00NmiggjF2v6dM=";
   };
 
   # for some reason, darwin uses /bin/sh echo native instead of echo binary, so
@@ -23,9 +20,24 @@ buildPythonApplication rec {
     substituteInPlace tests/test-git.t --replace "echo" "${coreutils}/bin/echo"
   '';
 
-  # ignore flake8 tests for the nix wrapped setup.py
-  checkPhase = ''
-    PATH=$PATH:$out/bin:${mercurial}/bin pytest .
+  propagatedBuildInputs = with python3.pkgs; [
+    ipython
+    nbformat
+  ];
+
+  checkInputs = [
+    coreutils
+    git
+    mercurial
+  ] ++ (with python3.pkgs; [
+    pytest-cram
+    pytestCheckHook
+  ]);
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export PATH=$out/bin:$PATH
+    git config --global init.defaultBranch main
   '';
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39e432804015..1ac2d5b718e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30551,7 +30551,7 @@ with pkgs;
     inherit (darwin) libiconv;
   };
 
-  nbstripout = callPackage ../applications/version-management/nbstripout { python = python3; };
+  nbstripout = callPackage ../applications/version-management/nbstripout { };
 
   ncmpc = callPackage ../applications/audio/ncmpc { };
 
