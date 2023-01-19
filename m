From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xmldiff: 2.4 -> 2.5
Date: Thu, 19 Jan 2023 16:42:59 +0000
Message-ID: <211605.patch.ec628a12443a@nixpkgs.nixlore.dev>
In-Reply-To: <211605@nixpkgs.nixlore.dev>
References: <211605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211605/commits/ec628a12443a82b1692dac4cb8b69c76d480afd3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xmldiff/default.nix        | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/xmldiff/default.nix b/pkgs/development/python-modules/xmldiff/default.nix
index 5d9120872242..27f66eb1e5dc 100644
--- a/pkgs/development/python-modules/xmldiff/default.nix
+++ b/pkgs/development/python-modules/xmldiff/default.nix
@@ -1,24 +1,35 @@
 { lib
 , buildPythonPackage
+, pythonOlder
 , fetchPypi
 , lxml
 , setuptools
-, six
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "xmldiff";
-  version = "2.4";
+  version = "2.5";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-Bb6iDOHyyWeGg7zODDupmB+H2StwnRkOAYvL8Efsz2M=";
+    sha256 = "sha256-bF8wvGXOboHZpwo8sCafe6YYUv1sqnoPv8Dt8zs8txc=";
   };
 
-  propagatedBuildInputs = [ lxml setuptools six ];
+  propagatedBuildInputs = [
+    lxml
+    setuptools
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
 
-  checkInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [
+    "xmldiff"
+  ];
 
   meta = with lib; {
     description = "Creates diffs of XML files";
