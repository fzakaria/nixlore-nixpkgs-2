From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3.pkgs.astropy: add build dependencies and fix constraints
Date: Tue, 01 Aug 2023 09:33:22 +0000
Message-ID: <246529.patch.4f143f166f86@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/4f143f166f863f338aaee1479b6d5f68d3cec438
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index a222dbe92eca..dbe14d229e06 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -9,6 +9,7 @@
 , cython
 , jinja2
 , setuptools-scm
+, wheel
 
 # runtime
 , numpy
@@ -32,6 +33,14 @@ buildPythonPackage {
     hash = "sha256-9q4noHf46oSQPvp2x5C5hWFzQaAISw0hw5H3o/MyrCM=";
   };
 
+  # 1. We can use numpy directly instead of oldest-supported-numpy.
+  # 2. Relax the cython constraint since we update it often in nixpkgs.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'oldest-supported-numpy' 'numpy' \
+      --replace 'cython==' 'cython>='
+  '';
+
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   nativeBuildInputs = [
@@ -40,6 +49,7 @@ buildPythonPackage {
     cython
     jinja2
     setuptools-scm
+    wheel
   ];
 
   propagatedBuildInputs = [
