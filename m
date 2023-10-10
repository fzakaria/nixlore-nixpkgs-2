From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sphinx-sitemap: apply feedback
Date: Tue, 10 Oct 2023 18:50:27 +0000
Message-ID: <260274.patch.ddd064543950@nixpkgs.nixlore.dev>
In-Reply-To: <260274@nixpkgs.nixlore.dev>
References: <260274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260274/commits/ddd064543950793cf68a05e8f30172f856295d24
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-sitemap/default.nix       | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-sitemap/default.nix b/pkgs/development/python-modules/sphinx-sitemap/default.nix
index 9f8a76d83d0c..da41fb56e7e0 100644
--- a/pkgs/development/python-modules/sphinx-sitemap/default.nix
+++ b/pkgs/development/python-modules/sphinx-sitemap/default.nix
@@ -2,8 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , sphinx
-, pytest
-,
+, pytestCheckHook
 }:
 let
   pname = "sphinx-sitemap";
@@ -11,6 +10,7 @@ let
 in
 buildPythonPackage {
   inherit pname version;
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -22,13 +22,14 @@ buildPythonPackage {
   ];
 
   nativeCheckInputs = [
-    pytest
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "--fixtures tests"
   ];
 
   doCheck = true;
-  checkPhase = ''
-    pytest --fixtures tests
-  '';
 
   meta = with lib; {
     changelog = "https://github.com/jdillard/sphinx-sitemap/releases/tag/v${version}";
