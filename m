From: "Leandro Reina" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyerfa: Fix cross compilation
Date: Mon, 14 Aug 2023 12:42:34 +0000
Message-ID: <249111.patch.d6c2f48b07fa@nixpkgs.nixlore.dev>
In-Reply-To: <249111@nixpkgs.nixlore.dev>
References: <249111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249111/commits/d6c2f48b07fa252af01a5db34ee0d7be354c0e2c
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build time error:
`ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'`.
---
 pkgs/development/python-modules/pyerfa/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyerfa/default.nix b/pkgs/development/python-modules/pyerfa/default.nix
index 4b9c5039f36a..bcfb8013ef7d 100644
--- a/pkgs/development/python-modules/pyerfa/default.nix
+++ b/pkgs/development/python-modules/pyerfa/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , jinja2
-, oldest-supported-numpy
 , setuptools-scm
 , wheel
 , liberfa
@@ -24,7 +23,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     jinja2
-    oldest-supported-numpy
+    numpy
     packaging
     setuptools-scm
     wheel
