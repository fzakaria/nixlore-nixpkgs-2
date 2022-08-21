From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.plac: fix/disable tests
Date: Sun, 21 Aug 2022 18:33:27 +0000
Message-ID: <187778.patch.530852a97190@nixpkgs.nixlore.dev>
In-Reply-To: <187778@nixpkgs.nixlore.dev>
References: <187778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187778/commits/530852a971909b923ca3a62be5acc4667be43349
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plac/default.nix           | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/plac/default.nix b/pkgs/development/python-modules/plac/default.nix
index f9d373e68dbe..752c7aab5e83 100644
--- a/pkgs/development/python-modules/plac/default.nix
+++ b/pkgs/development/python-modules/plac/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, unittestCheckHook
+, fetchFromGitHub
+, python
 , pythonOlder
 }:
 
@@ -12,14 +12,23 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-OL3YZNBFD7dIGTqoF7nEWKj1MZ+/l7ImEVHPwKWBIJA=";
+  src = fetchFromGitHub {
+    owner = "ialbert";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-U3k97YJhQjulYNWcKVx96/5zND5VfsRjA3ZZHWhcDNg=";
   };
 
-  checkInputs = [ unittestCheckHook ];
+  # tests are broken, see https://github.com/ialbert/plac/issues/74
+  doCheck = false;
 
-  unittestFlagsArray = [ "-s" "doc" "-p" "*test_plac*" ];
+  checkPhase = ''
+    runHook preCheck
+
+    ${python.interpreter} doc/test_plac.py
+
+    runHook postCheck
+  '';
 
   pythonImportsCheck = [
     "plac"
