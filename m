From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python310Packages.wheel: 0.38.4 -> 0.40.0
Date: Wed, 17 May 2023 15:42:51 +0000
Message-ID: <232451.patch.2759ff22df6b@nixpkgs.nixlore.dev>
In-Reply-To: <232451@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451/commits/2759ff22df6b1936d69fae76e445b11bf0c665cd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wheel/default.nix          | 31 ++++++++++++++-----
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/wheel/default.nix b/pkgs/development/python-modules/wheel/default.nix
index 3be508a0ec59..40598c99f1fd 100644
--- a/pkgs/development/python-modules/wheel/default.nix
+++ b/pkgs/development/python-modules/wheel/default.nix
@@ -1,20 +1,25 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, bootstrapped-pip
-, setuptools
+
+# build
+, flit-core
+, python
+
+# install
+, installer
 }:
 
 buildPythonPackage rec {
   pname = "wheel";
-  version = "0.38.4";
+  version = "0.40.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = pname;
     rev = version;
-    hash = "sha256-yZLU0t/nz6kfnnoLL15bybOxN4+SJUaTJsCpGffl1QU=";
+    hash = "sha256-WZ0KUy2Y6uWoalwQ1jxipo2XvLHlxMoCqbpNWW6H4PQ=";
     name = "${pname}-${version}-source";
     postFetch = ''
       cd $out
@@ -25,10 +30,22 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    bootstrapped-pip
-    setuptools
+    flit-core
+    installer
   ];
 
+  buildPhase = ''
+    runHook preBuild
+    ${python.interpreter} -m flit_core.wheel
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ${python.interpreter} -m installer --prefix "$out" dist/*.whl
+    runHook postInstall
+  '';
+
   # No tests in archive
   doCheck = false;
   pythonImportsCheck = [ "wheel" ];
@@ -52,6 +69,6 @@ buildPythonPackage rec {
       and as such there is no stable, public API.
     '';
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ siriobalmelli ];
+    maintainers = teams.python.members;
   };
 }
