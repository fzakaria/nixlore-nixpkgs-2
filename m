From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.zope-lifecycleevent: refactor
Date: Wed, 11 Oct 2023 03:22:21 +0000
Message-ID: <260342.patch.58b0faf3881b@nixpkgs.nixlore.dev>
In-Reply-To: <260342@nixpkgs.nixlore.dev>
References: <260342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260342/commits/58b0faf3881b01ffb1894fc3c0b0c4dc56c03923
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zope-lifecycleevent/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zope-lifecycleevent/default.nix b/pkgs/development/python-modules/zope-lifecycleevent/default.nix
index 31077143f381..619817d41fd2 100644
--- a/pkgs/development/python-modules/zope-lifecycleevent/default.nix
+++ b/pkgs/development/python-modules/zope-lifecycleevent/default.nix
@@ -2,13 +2,15 @@
 , buildPythonPackage
 , fetchPypi
 , isPy3k
+, setuptools
 , zope_event
-, zope-component
+, zope_interface
 }:
 
 buildPythonPackage rec {
   pname = "zope-lifecycleevent";
   version = "4.4";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zope.lifecycleevent";
@@ -16,7 +18,11 @@ buildPythonPackage rec {
     hash = "sha256-9ahU6J/5fe6ke/vqN4u77yeJ0uDMkKHB2lfZChzmfLU=";
   };
 
-  propagatedBuildInputs = [ zope_event zope-component ];
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [ zope_event zope_interface ];
 
   # namespace colides with local directory
   doCheck = false;
@@ -30,8 +36,8 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/zopefoundation/zope.lifecycleevent";
     description = "Object life-cycle events";
-    license = licenses.zpl20;
+    changelog = "https://github.com/zopefoundation/zope.lifecycleevent/blob/${version}/CHANGES.rst";
+    license = licenses.zpl21;
     maintainers = with maintainers; [ goibhniu ];
   };
-
 }
