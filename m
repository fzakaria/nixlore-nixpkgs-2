From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gruut: 1.2.3 -> 1.3.0
Date: Fri, 23 Jul 2021 00:13:14 +0000
Message-ID: <131148.patch.969c3b44e03d@nixpkgs.nixlore.dev>
In-Reply-To: <131148@nixpkgs.nixlore.dev>
References: <131148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131148/commits/969c3b44e03deeb21ca63469560f6eaea3914836
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gruut/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gruut/default.nix b/pkgs/development/python-modules/gruut/default.nix
index 75d0c365e610..5a3003d29e49 100644
--- a/pkgs/development/python-modules/gruut/default.nix
+++ b/pkgs/development/python-modules/gruut/default.nix
@@ -7,6 +7,7 @@
 , gruut-ipa
 , jsonlines
 , num2words
+, numpy
 , python-crfsuite
 , dataclasses
 , python
@@ -14,9 +15,11 @@
 
 let
   langPkgs = [
+    "ar"
     "cs"
     "de"
     "es"
+    "fa"
     "fr"
     "it"
     "nl"
@@ -28,14 +31,14 @@ let
 in
 buildPythonPackage rec {
   pname = "gruut";
-  version = "1.2.3";
+  version = "1.3.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-qY4xsoVk1hyY9dYmVXaqDRjcShUQmp8VZOzAQNiC6EM=";
+    sha256 = "sha256-pJ7HwFOyEsKR/IlntOUomK2WXuD7B8kJ63dcSwvzBb4=";
   };
 
   postPatch = ''
@@ -48,6 +51,7 @@ buildPythonPackage rec {
     gruut-ipa
     jsonlines
     num2words
+    numpy
     python-crfsuite
   ] ++ lib.optionals (pythonOlder "3.7") [
     dataclasses
