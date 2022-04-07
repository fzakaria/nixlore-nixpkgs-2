From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3Packages.potentials: add missing dependencies
Date: Thu, 07 Apr 2022 06:38:51 +0000
Message-ID: <167647.patch.3a7060e41090@nixpkgs.nixlore.dev>
In-Reply-To: <167647@nixpkgs.nixlore.dev>
References: <167647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167647/commits/3a7060e4109083b0ee4695a809784977ca1e9e0a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85585e9d13c9e729ecb453b26bc2426aaab17aed)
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
 
