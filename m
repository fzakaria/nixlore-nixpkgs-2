From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdftotext: fix build on darwin
Date: Thu, 18 Nov 2021 18:26:46 +0000
Message-ID: <146519.patch.a99b17ba2efa@nixpkgs.nixlore.dev>
In-Reply-To: <146519@nixpkgs.nixlore.dev>
References: <146519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146519/commits/a99b17ba2efae4ddee9577a18f6aa7ddaf19c213
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setup.py file tries to call brew command to locate the Homebrew
version of poppler. Patch the file to stop the call and use the poppler
derivation instead.
---
 pkgs/development/python-modules/pdftotext/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pdftotext/default.nix b/pkgs/development/python-modules/pdftotext/default.nix
index dd22bc5be65b..2ba18dd92e4e 100644
--- a/pkgs/development/python-modules/pdftotext/default.nix
+++ b/pkgs/development/python-modules/pdftotext/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, poppler }:
+{ lib, stdenv, buildPythonPackage, fetchPypi, poppler }:
 
 buildPythonPackage rec {
   pname = "pdftotext";
@@ -9,6 +9,11 @@ buildPythonPackage rec {
     sha256 = "a067c121654917ecbe07fbd71c807c34bbdb1ea029e269ddd11925ee7e191d3f";
   };
 
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace setup.py \
+        --replace '= brew_poppler_include()' '= "${lib.getDev poppler}/include", "${lib.getLib poppler}/lib"'
+  '';
+
   buildInputs = [ poppler ];
 
   meta = with lib; {
