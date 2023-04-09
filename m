From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/64] python310Packages.et_xmlfile: normalize pname
Date: Sun, 09 Apr 2023 21:36:08 +0000
Message-ID: <225505.patch.d98c63c9521a@nixpkgs.nixlore.dev>
In-Reply-To: <225505@nixpkgs.nixlore.dev>
References: <225505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225505/commits/d98c63c9521ad3a285242a190f4ad1f4b75259bd
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/et_xmlfile/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/et_xmlfile/default.nix b/pkgs/development/python-modules/et_xmlfile/default.nix
index 538ed10cde36..9e3416540f75 100644
--- a/pkgs/development/python-modules/et_xmlfile/default.nix
+++ b/pkgs/development/python-modules/et_xmlfile/default.nix
@@ -6,15 +6,20 @@
 }:
 
 buildPythonPackage rec {
+  pname = "et-xmlfile";
   version = "1.0.1";
-  pname = "et_xmlfile";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "et_xmlfile";
+    inherit version;
     sha256="0nrkhcb6jdrlb6pwkvd4rycw34y3s931hjf409ij9xkjsli9fkb1";
   };
 
-  nativeCheckInputs = [ lxml pytest ];
+  nativeCheckInputs = [
+    lxml
+    pytest
+  ];
+
   checkPhase = ''
     py.test $out
   '';
@@ -36,5 +41,4 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
-
 }
