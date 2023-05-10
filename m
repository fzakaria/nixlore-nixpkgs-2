From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python310Packages.beautifulsoup4: 4.11.2 -> 4.12.2
Date: Wed, 10 May 2023 07:13:38 +0000
Message-ID: <231026.patch.de9cb16e7774@nixpkgs.nixlore.dev>
In-Reply-To: <231026@nixpkgs.nixlore.dev>
References: <231026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231026/commits/de9cb16e77745c80cb05e8a816e0fef92109f8b2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.launchpad.net/beautifulsoup/tree/CHANGELOG?h=4.12.2
---
 .../python-modules/beautifulsoup4/default.nix | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
index 09d2e90e16e0..4a9063365d68 100644
--- a/pkgs/development/python-modules/beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/beautifulsoup4/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , chardet
+, hatchling
 , html5lib
 , lxml
 , pytestCheckHook
@@ -12,8 +13,8 @@
 
 buildPythonPackage rec {
   pname = "beautifulsoup4";
-  version = "4.11.2";
-  format = "setuptools";
+  version = "4.12.2";
+  format = "pyproject";
 
   outputs = ["out" "doc"];
 
@@ -21,23 +22,31 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vEvdpnF95aKYdDb7jXL0XckN2Fa9/VEqExTOkDSaAQY=";
+    hash = "sha256-SSu8adyjXRLarHHE2xv/8Mh2wA70ov+sziJtRjjrcto=";
   };
 
   nativeBuildInputs = [
+    hatchling
     sphinxHook
   ];
 
   propagatedBuildInputs = [
     chardet
-    html5lib
-    lxml
     soupsieve
   ];
 
+  passthru.optional-dependencies = {
+    html5lib = [
+      html5lib
+    ];
+    lxml = [
+      lxml
+    ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
-  ];
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
   pythonImportsCheck = [
     "bs4"
@@ -45,8 +54,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     changelog = "https://git.launchpad.net/beautifulsoup/tree/CHANGELOG?h=${version}";
-    homepage = "http://crummy.com/software/BeautifulSoup/bs4/";
     description = "HTML and XML parser";
+    homepage = "http://crummy.com/software/BeautifulSoup/bs4/";
     license = licenses.mit;
     maintainers = with maintainers; [ domenkozar ];
   };
