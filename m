From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.importlib-metadata: 6.0.0 -> 6.7.0
Date: Sat, 24 Jun 2023 02:13:30 +0000
Message-ID: <239503.patch.ff6917cb0cad@nixpkgs.nixlore.dev>
In-Reply-To: <239503@nixpkgs.nixlore.dev>
References: <239503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239503/commits/ff6917cb0cad19ef2cc21defeaee8556b5e181d5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../importlib-metadata/default.nix            | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
index bb9a8990868a..4180d208ebf3 100644
--- a/pkgs/development/python-modules/importlib-metadata/default.nix
+++ b/pkgs/development/python-modules/importlib-metadata/default.nix
@@ -1,34 +1,33 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pythonOlder
 , setuptools
 , setuptools-scm
 , typing-extensions
-, toml
 , zipp
 }:
 
 buildPythonPackage rec {
   pname = "importlib-metadata";
-  version = "6.0.0";
+  version = "6.7.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    pname = "importlib_metadata";
-    inherit version;
-    hash = "sha256-41S+3rYO+mr/3MiuEhtzVEp6p0FW0EcxGUj21xHNN40=";
+  src = fetchFromGitHub {
+    owner = "python";
+    repo = "importlib_metadata";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-73AkriM1QgXKOlrCxrC/AG+IEXjo+kPjQrxfVFHIJlc=";
   };
 
   nativeBuildInputs = [
-    setuptools # otherwise cross build fails
+    setuptools
     setuptools-scm
   ];
 
   propagatedBuildInputs = [
-    toml
     zipp
   ] ++ lib.optionals (pythonOlder "3.8") [
     typing-extensions
@@ -41,6 +40,8 @@ buildPythonPackage rec {
     "importlib_metadata"
   ];
 
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   meta = with lib; {
     description = "Read metadata from Python packages";
     homepage = "https://importlib-metadata.readthedocs.io/";
