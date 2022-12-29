From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sphinxcontrib-tikz: remove hard-coding executable dep paths
Date: Thu, 29 Dec 2022 12:58:24 +0000
Message-ID: <208229.patch.ae920c103231@nixpkgs.nixlore.dev>
In-Reply-To: <208229@nixpkgs.nixlore.dev>
References: <208229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208229/commits/ae920c103231acad922012ccd3d0cfe5b41e7a58
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-tikz/default.nix         | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-tikz/default.nix b/pkgs/development/python-modules/sphinxcontrib-tikz/default.nix
index f74a43687be0..493a48f9cf8d 100644
--- a/pkgs/development/python-modules/sphinxcontrib-tikz/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-tikz/default.nix
@@ -2,8 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , sphinx
-, pdf2svg
-, texliveSmall
 }:
 
 buildPythonPackage rec {
@@ -16,12 +14,6 @@ buildPythonPackage rec {
     hash = "sha256-8f9FNx6WMopcqihUzNlQoPBGYoW2YkFi6W1iaFLD4qU=";
   };
 
-  postPatch = ''
-    substituteInPlace sphinxcontrib/tikz.py \
-      --replace "config.latex_engine" "'${texliveSmall.withPackages (ps: with ps; [ standalone pgfplots ])}/bin/pdflatex'" \
-      --replace "system(['pdf2svg'" "system(['${pdf2svg}/bin/pdf2svg'"
-  '';
-
   propagatedBuildInputs = [ sphinx ];
 
   # no tests in package
