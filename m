From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.sphinxcontrib-spelling: add pythonImportsCheck
Date: Sun, 01 May 2022 12:25:01 +0000
Message-ID: <171125.patch.5561de6b331d@nixpkgs.nixlore.dev>
In-Reply-To: <171125@nixpkgs.nixlore.dev>
References: <171125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171125/commits/5561de6b331d5f2d3c57dc5ca41807fb0b1e719d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-spelling/default.nix        | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
index 8af7b8b50029..4e91f1944bdc 100644
--- a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
@@ -6,28 +6,43 @@
 , sphinx
 , pyenchant
 , pbr
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-spelling";
   version = "7.3.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-OBnRJinZXgyQkiT6QLRipn4K2zIdUCg9f8DRFobIrH4=";
+    hash = "sha256-OBnRJinZXgyQkiT6QLRipn4K2zIdUCg9f8DRFobIrH4=";
   };
 
-  propagatedBuildInputs = [ sphinx pyenchant pbr ]
-    ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  nativeBuildInputs = [
+    pbr
+  ];
+
+  propagatedBuildInputs = [
+    sphinx
+    pyenchant
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
+  ];
 
   # No tests included
   doCheck = false;
 
+  pythonImportsCheck = [
+    "sphinxcontrib.spelling"
+  ];
+
   meta = with lib; {
     description = "Sphinx spelling extension";
-    homepage = "https://bitbucket.org/dhellmann/sphinxcontrib-spelling";
-    maintainers = with maintainers; [ ];
+    homepage = "https://github.com/sphinx-contrib/spelling";
     license = licenses.bsd2;
+    maintainers = with maintainers; [ ];
   };
-
 }
