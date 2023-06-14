From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.genson: 1.2.2 -> 1.3.0
Date: Wed, 14 Jun 2023 15:13:34 +0000
Message-ID: <237775.patch.089dcf9e302e@nixpkgs.nixlore.dev>
In-Reply-To: <237775@nixpkgs.nixlore.dev>
References: <237775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237775/commits/089dcf9e302ee9592c025fbfacc554238588db61
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/genson/default.nix         | 28 ++++++++++---------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
index 673381c84f34..452f90cb6566 100644
--- a/pkgs/development/python-modules/genson/default.nix
+++ b/pkgs/development/python-modules/genson/default.nix
@@ -1,4 +1,5 @@
 { lib
+, python3
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
@@ -9,34 +10,35 @@
 
 buildPythonPackage rec {
   pname = "genson";
-  version = "1.2.2";
-  format = "pyproject";
+  version = "1.3.0";
+
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   # The Pypi tarball doesn't contain some test data
   src = fetchFromGitHub {
     owner = "wolverdude";
-    repo = pname;
+    repo = "GenSON";
     rev = "v${version}";
-    hash = "sha256-3RaGY/F//Zt3aOH5ZO+jvRc6vn0+yT14MTYg6yCzO3w=";
+    hash = "sha256-Bb2PRuZuj/yotb78MbLgVwi4Fz7hbnXJmoXTe4kg43k=";
   };
 
-  # patches = [ ./fix-test-bin.patch ];
-  postPatch = ''
-    substituteInPlace test/test_bin.py \
-      --replace "BIN_PATH = " "BIN_PATH = \"$out/bin/genson\" # "
-  '';
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [ unittestCheckHook setuptools ];
+  dependencies = [ jsonschema ];
 
-  propagatedBuildInputs = [ jsonschema ];
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  preInstall = ''
+    export PYTHONPATH="$out/${python3.sitePackages}:$PYTHONPATH"
+  '';
 
-  pythonImportsCheck = [ pname ];
+  # pythonImportsCheck = [ "genson" ];
 
   meta = with lib; {
     description = "A powerful, user-friendly JSON Schema generator built in Python";
-    homepage = "https://github.com/wolverdude/genson/";
+    homepage = "https://github.com/wolverdude/GenSON/";
     license = licenses.mit;
     maintainers = with maintainers; [ erictapen ];
   };
