From: "Anthony Roussel" <anthony.roussel17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buku: fix check inputs and remove PYTHONIOENCODING hack
Date: Thu, 04 Aug 2022 19:55:22 +0000
Message-ID: <185152.patch.61a1465e26db@nixpkgs.nixlore.dev>
In-Reply-To: <185152@nixpkgs.nixlore.dev>
References: <185152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185152/commits/61a1465e26dbcf9941c6e035b7d9a3b476b315a1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PYTHONIOENCODING hack is not needed anymore
---
 pkgs/applications/misc/buku/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
index 5b5254ba4ce4..702440c32b5e 100644
--- a/pkgs/applications/misc/buku/default.nix
+++ b/pkgs/applications/misc/buku/default.nix
@@ -35,6 +35,10 @@ with python3.pkgs; buildPythonApplication rec {
     pyyaml
     mypy-extensions
     click
+    pylint
+    flake8
+    pytest-cov
+    pyyaml
   ];
 
   propagatedBuildInputs = [
@@ -45,20 +49,7 @@ with python3.pkgs; buildPythonApplication rec {
     html5lib
   ] ++ lib.optionals withServer serverRequire;
 
-  postPatch = ''
-    # Jailbreak problematic dependencies
-    sed -i \
-      -e "s,'PyYAML.*','PyYAML',g" \
-      -e "/'pytest-cov/d" \
-      -e "/'pylint/d" \
-      -e "/'flake8/d" \
-      setup.py
-  '';
-
   preCheck = ''
-    # Fixes two tests for wrong encoding
-    export PYTHONIOENCODING=utf-8
-
     # Disables a test which requires internet
     substituteInPlace tests/test_bukuDb.py \
       --replace "@pytest.mark.slowtest" "@unittest.skip('skipping')" \
