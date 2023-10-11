From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.zope-lifecycleevent: 4.4 -> 5.0
Date: Wed, 11 Oct 2023 03:22:22 +0000
Message-ID: <260342.patch.60995e325c4d@nixpkgs.nixlore.dev>
In-Reply-To: <260342@nixpkgs.nixlore.dev>
References: <260342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260342/commits/60995e325c4dcb045fc58395928d2ebf39c7d4c2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.lifecycleevent/blob/5.0/CHANGES.rst
---
 .../python-modules/zope-lifecycleevent/default.nix    | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zope-lifecycleevent/default.nix b/pkgs/development/python-modules/zope-lifecycleevent/default.nix
index 619817d41fd2..fc6b0005ffac 100644
--- a/pkgs/development/python-modules/zope-lifecycleevent/default.nix
+++ b/pkgs/development/python-modules/zope-lifecycleevent/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPy3k
+, pythonOlder
 , setuptools
 , zope_event
 , zope_interface
@@ -9,13 +9,15 @@
 
 buildPythonPackage rec {
   pname = "zope-lifecycleevent";
-  version = "4.4";
+  version = "5.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     pname = "zope.lifecycleevent";
     inherit version;
-    hash = "sha256-9ahU6J/5fe6ke/vqN4u77yeJ0uDMkKHB2lfZChzmfLU=";
+    hash = "sha256-6tP7SW52FPm1adFtrUt4BSsKwhh1utjWbKNQNS2bb50=";
   };
 
   nativeBuildInputs = [
@@ -27,8 +29,7 @@ buildPythonPackage rec {
   # namespace colides with local directory
   doCheck = false;
 
-  # zope uses pep 420 namespaces for python3, doesn't work with nix + python2
-  pythonImportsCheck = lib.optionals isPy3k [
+  pythonImportsCheck = [
     "zope.lifecycleevent"
     "zope.interface"
   ];
