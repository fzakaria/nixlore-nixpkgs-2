From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.potentials: add missing dependencies
Date: Fri, 26 Nov 2021 20:46:09 +0000
Message-ID: <147528.patch.85585e9d13c9@nixpkgs.nixlore.dev>
In-Reply-To: <147528@nixpkgs.nixlore.dev>
References: <147528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147528/commits/85585e9d13c9e729ecb453b26bc2426aaab17aed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/potentials/default.nix     | 30 +++++++++++--------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/potentials/default.nix b/pkgs/development/python-modules/potentials/default.nix
index 24db19b3c065..ea7fc4654284 100644
--- a/pkgs/development/python-modules/potentials/default.nix
+++ b/pkgs/development/python-modules/potentials/default.nix
@@ -1,19 +1,21 @@
 { lib
+, bibtexparser
 , buildPythonPackage
-, fetchPypi
-, ipywidgets
 , cdcs
-, bibtexparser
+, datamodeldict
+, fetchPypi
 , habanero
+, ipywidgets
+, lxml
+, matplotlib
+, numpy
 , pandas
+, pytestCheckHook
+, pythonOlder
 , requests
-, numpy
-, matplotlib
+, scipy
 , unidecode
-, datamodeldict
 , xmltodict
-, pytestCheckHook
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -29,16 +31,18 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    ipywidgets
-    cdcs
     bibtexparser
+    cdcs
+    datamodeldict
     habanero
+    ipywidgets
+    lxml
+    matplotlib
+    numpy
     pandas
     requests
-    numpy
-    matplotlib
+    scipy
     unidecode
-    datamodeldict
     xmltodict
   ];
 
