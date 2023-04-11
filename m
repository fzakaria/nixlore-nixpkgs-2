From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woob: 3.4->3.5
Date: Tue, 11 Apr 2023 10:25:05 +0000
Message-ID: <225721.patch.2e0b3b916263@nixpkgs.nixlore.dev>
In-Reply-To: <225721@nixpkgs.nixlore.dev>
References: <225721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225721/commits/2e0b3b9162630f4b1d9ef62858d6623beb85a527
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/woob/default.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
index fb9f9f930d19..a1d006fb15ee 100644
--- a/pkgs/development/python-modules/woob/default.nix
+++ b/pkgs/development/python-modules/woob/default.nix
@@ -9,9 +9,9 @@
 , lxml
 , nose
 , packaging
-, pdm-pep517
 , pillow
 , prettytable
+, pycountry
 , python-dateutil
 , pythonOlder
 , pyyaml
@@ -24,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "woob";
-  version = "3.4";
+  version = "3.5";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -33,12 +33,11 @@ buildPythonPackage rec {
     owner = "woob";
     repo = pname;
     rev = version;
-    hash = "sha256-qVE1FQK3+jBKIHW+s1iNZwy8Srb2kQhWNTlZyzc1/jE=";
+    hash = "sha256-Yb3AgUSqr9r2TIymiEUIhKThNC7yjQEkhi8GSI9fqNA=";
   };
 
   nativeBuildInputs = [
     packaging
-    pdm-pep517
   ];
 
   propagatedBuildInputs = [
@@ -51,19 +50,13 @@ buildPythonPackage rec {
     packaging
     pillow
     prettytable
+    pycountry
     pyyaml
     requests
     termcolor
     unidecode
   ];
 
-  patches = [
-    (fetchpatch {
-      url = "https://gitlab.com/woob/woob/-/commit/861b1bb92be53998d8174dcca6fa643d1c7cde12.patch";
-      sha256 = "sha256-IXcE59pMFtPLTOYa2inIvuA14USQvck6Q4hrKZTC0DE=";
-    })
-  ];
-
   nativeCheckInputs = [
     nose
   ];
