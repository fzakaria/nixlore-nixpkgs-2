From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.metakernel: add changelog to meta
Date: Wed, 14 Dec 2022 01:08:24 +0000
Message-ID: <205996.patch.1a1a65f88224@nixpkgs.nixlore.dev>
In-Reply-To: <205996@nixpkgs.nixlore.dev>
References: <205996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205996/commits/1a1a65f88224d79960a02bce5dd32ace97922918
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- adjust inputs
- add pythonImportsCheck
---
 .../python-modules/metakernel/default.nix     | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/metakernel/default.nix b/pkgs/development/python-modules/metakernel/default.nix
index c99eb2ab65e4..128d92129c46 100644
--- a/pkgs/development/python-modules/metakernel/default.nix
+++ b/pkgs/development/python-modules/metakernel/default.nix
@@ -3,6 +3,9 @@
 , fetchPypi
 , hatchling
 , ipykernel
+, jedi
+, pexpect
+, jupyter_core
 }:
 
 buildPythonPackage rec {
@@ -10,23 +13,35 @@ buildPythonPackage rec {
   version = "0.29.4";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-kxrF/Msxjht7zGs0aEcL/Sf0qwcLiSoDPDUlE7Lrcmg=";
+    hash = "sha256-kxrF/Msxjht7zGs0aEcL/Sf0qwcLiSoDPDUlE7Lrcmg=";
   };
 
   nativeBuildInputs = [
     hatchling
   ];
 
-  propagatedBuildInputs = [ ipykernel ];
+  propagatedBuildInputs = [
+    ipykernel
+    jedi
+    jupyter_core
+    pexpect
+  ];
 
   # Tests hang, so disable
   doCheck = false;
 
+  pythonImportsCheck = [
+    "metakernel"
+  ];
+
   meta = with lib; {
     description = "Jupyter/IPython Kernel Tools";
     homepage = "https://github.com/Calysto/metakernel";
+    changelog = "https://github.com/Calysto/metakernel/blob/v${version}/CHANGELOG.md";
     license = licenses.bsd3;
     maintainers = with maintainers; [ thomasjm ];
   };
