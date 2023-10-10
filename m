From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sphinx-sitemap: disable tests
Date: Tue, 10 Oct 2023 18:50:28 +0000
Message-ID: <260274.patch.67a7b75bbdb5@nixpkgs.nixlore.dev>
In-Reply-To: <260274@nixpkgs.nixlore.dev>
References: <260274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260274/commits/67a7b75bbdb53e9e0ec0368864298f09d0232c2b
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-sitemap/default.nix       | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-sitemap/default.nix b/pkgs/development/python-modules/sphinx-sitemap/default.nix
index da41fb56e7e0..ecb477980c1d 100644
--- a/pkgs/development/python-modules/sphinx-sitemap/default.nix
+++ b/pkgs/development/python-modules/sphinx-sitemap/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , sphinx
-, pytestCheckHook
 }:
 let
   pname = "sphinx-sitemap";
@@ -21,15 +20,9 @@ buildPythonPackage {
     sphinx
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  pytestFlagsArray = [
-    "--fixtures tests"
-  ];
-
-  doCheck = true;
+  # Latest tests do not pass on Sphinx5, although it is supported
+  # Ref: https://github.com/jdillard/sphinx-sitemap/blob/ce244e9e1e05f09c566432f6a89bcd6f6ebe83bf/tox.ini#L18C25-L18C25
+  doCheck = false;
 
   meta = with lib; {
     changelog = "https://github.com/jdillard/sphinx-sitemap/releases/tag/v${version}";
