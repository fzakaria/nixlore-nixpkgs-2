From: "Leandro Reina" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.astropy: Fix cross compilation
Date: Mon, 14 Aug 2023 12:43:29 +0000
Message-ID: <249112.patch.d2cc563c1fca@nixpkgs.nixlore.dev>
In-Reply-To: <249112@nixpkgs.nixlore.dev>
References: <249112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249112/commits/d2cc563c1fca0857fa1c3a18caf13c761a1ba34a
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build time error:
`ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'`.
---
 pkgs/development/python-modules/astropy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index 2176a6ff1fc3..539bf7bff482 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -7,7 +7,6 @@
 , astropy-extension-helpers
 , cython
 , jinja2
-, oldest-supported-numpy
 , setuptools-scm
 , wheel
 
@@ -42,7 +41,7 @@ buildPythonPackage {
     astropy-extension-helpers
     cython
     jinja2
-    oldest-supported-numpy
+    numpy
     setuptools-scm
     wheel
   ];
