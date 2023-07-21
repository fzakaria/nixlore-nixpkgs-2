From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/31] python310Packages.sphinxcontrib-httpdomain: remove *-nspkg.pth file
Date: Fri, 21 Jul 2023 07:34:16 +0000
Message-ID: <244625.patch.b3dd023e929a@nixpkgs.nixlore.dev>
In-Reply-To: <244625@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625/commits/b3dd023e929a52ac8a2e57c27e8931c8998a802c
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-httpdomain/default.nix  | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-httpdomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-httpdomain/default.nix
index ae4a571f0bb5..3423ecc07deb 100644
--- a/pkgs/development/python-modules/sphinxcontrib-httpdomain/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-httpdomain/default.nix
@@ -1,18 +1,24 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptoolsLegacyNamespaceHook
 , sphinx
 }:
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-httpdomain";
   version = "1.8.1";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-bC3+bKKC119m3zM4absM5zMcAbR122gJ/50Qe3zf4Es=";
   };
 
+  nativeBuildInputs = [
+    setuptoolsLegacyNamespaceHook
+  ];
+
   propagatedBuildInputs = [ sphinx ];
 
   # Check is disabled due to this issue:
@@ -21,8 +27,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Provides a Sphinx domain for describing RESTful HTTP APIs";
-    homepage = "https://bitbucket.org/birkenfeld/sphinx-contrib";
+    homepage = "https://github.com/sphinx-contrib/httpdomain";
     license = licenses.bsd0;
   };
-
 }
