From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.spacy: 3.0.6 -> 3.1.3
Date: Thu, 23 Sep 2021 11:27:09 +0000
Message-ID: <139142.patch.d75d8ab0b95b@nixpkgs.nixlore.dev>
In-Reply-To: <139142@nixpkgs.nixlore.dev>
References: <139142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139142/commits/d75d8ab0b95b9410632ed8382800bbd740470a44
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spacy/default.nix          | 42 +++++++++++--------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 376686e0a6e5..5742b7ac6016 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -1,37 +1,40 @@
 { lib
+, blis
 , buildPythonPackage
 , callPackage
-, fetchPypi
-, pythonOlder
-, pytest
-, blis
 , catalogue
 , cymem
+, fetchPypi
 , jinja2
 , jsonschema
 , murmurhash
 , numpy
-, pathlib
+, packaging
+, pathy
 , preshed
+, pydantic
+, pytest
+, pythonOlder
 , requests
 , setuptools
-, srsly
 , spacy-legacy
+, srsly
 , thinc
+, tqdm
 , typer
+, typing-extensions
 , wasabi
-, packaging
-, pathy
-, pydantic
 }:
 
 buildPythonPackage rec {
   pname = "spacy";
-  version = "3.0.6";
+  version = "3.1.3";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ViirifH1aAmciAsSqcN/Ts4pq4kmBmDP33KMAnEYecU=";
+    sha256 = "18n200hjdz6jlixx214xwyxwaj611srsn64glhp1k5vrl9j4w22q";
   };
 
   propagatedBuildInputs = [
@@ -42,18 +45,21 @@ buildPythonPackage rec {
     jsonschema
     murmurhash
     numpy
+    packaging
+    pathy
     preshed
+    pydantic
     requests
     setuptools
-    srsly
     spacy-legacy
+    srsly
     thinc
-    wasabi
-    packaging
-    pathy
-    pydantic
+    tqdm
     typer
-  ] ++ lib.optional (pythonOlder "3.4") pathlib;
+    wasabi
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    typing-extensions
+  ];
 
   checkInputs = [
     pytest
@@ -67,7 +73,7 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace setup.cfg \
       --replace "blis>=0.4.0,<0.8.0" "blis>=0.4.0,<1.0" \
-      --replace "pydantic>=1.7.1,<1.8.0" "pydantic>=1.7.1,<1.8.3"
+      --replace "pydantic>=1.7.4,!=1.8,!=1.8.1,<1.9.0" "pydantic<1.9.0"
   '';
 
   pythonImportsCheck = [ "spacy" ];
