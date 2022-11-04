From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/95] python3Packages.pandas: 1.4.4 -> 1.5.1
Date: Fri, 04 Nov 2022 07:14:50 +0000
Message-ID: <199470.patch.63e908e7ae84@nixpkgs.nixlore.dev>
In-Reply-To: <199470@nixpkgs.nixlore.dev>
References: <199470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199470/commits/63e908e7ae8427717edcb6f45167810b6b9e3b9f
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 9125b96a014c..354c03fee5bd 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -5,6 +5,7 @@
 , python
 , pythonOlder
 , cython
+, matplotlib
 , numpy
 , python-dateutil
 , pytz
@@ -28,13 +29,13 @@
 
 buildPythonPackage rec {
   pname = "pandas";
-  version = "1.4.4";
+  version = "1.5.1";
   format = "setuptools";
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-q2wNc4YXtnUYPl8o2zK1FItpStm7oKQMPqJtlrQx22c=";
+    hash = "sha256-JJzsXypbIglkQL2FwzEGthAuBnIgSr0tXAFBBkWYBO4=";
   };
 
   nativeBuildInputs = [ cython ];
@@ -48,9 +49,9 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    glibcLocales
     hypothesis
     jinja2
+    matplotlib
     pytest-asyncio
     pytest-xdist
     pytestCheckHook
