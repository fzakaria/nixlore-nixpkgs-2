From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.mkdocs: get tests passing
Date: Sun, 23 Jan 2022 17:39:14 +0000
Message-ID: <156347.patch.ba480d77224a@nixpkgs.nixlore.dev>
In-Reply-To: <156347@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347/commits/ba480d77224a53550d538071ea672f4d4ec167b2
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mkdocs/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
index c73ed266f51d..7d4f1cc66c6e 100644
--- a/pkgs/development/python-modules/mkdocs/default.nix
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -58,15 +58,18 @@ buildPythonPackage rec {
   checkInputs = [
     Babel
     mock
-    pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "mkdocs/tests/*.py" ];
 
-  disabledTests = [
-    # Don't start a test server
-    "testing_server"
-  ];
+  checkPhase = ''
+    set -euo pipefail
+
+    runHook preCheck
+
+    python -m unittest discover -v -p '*tests.py' mkdocs --top-level-directory .
+
+    runHook postCheck
+  '';
 
   pythonImportsCheck = [ "mkdocs" ];
 
