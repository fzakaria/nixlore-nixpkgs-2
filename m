From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] python310Packages.sphinxcontrib-jsmath: remove *-nspkg.pth file
Date: Fri, 21 Jul 2023 07:34:29 +0000
Message-ID: <244625.patch.67a741598a3f@nixpkgs.nixlore.dev>
In-Reply-To: <244625@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625/commits/67a741598a3fd1ba099e625b682e2a79bedaf120
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-jsmath/default.nix    | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-jsmath/default.nix b/pkgs/development/python-modules/sphinxcontrib-jsmath/default.nix
index da630c6ee96d..640b0462a4b1 100644
--- a/pkgs/development/python-modules/sphinxcontrib-jsmath/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-jsmath/default.nix
@@ -1,19 +1,23 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPy27
+, setuptoolsLegacyNamespaceHook
 }:
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-jsmath";
   version = "1.0.1";
-  disabled = isPy27;
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "a9925e4a4587247ed2191a22df5f6970656cb8ca2bd6284309578f2153e0c4b8";
+    hash = "sha256-qZJeSkWHJH7SGRoi319pcGVsuMor1ihDCVePIVPgxLg=";
   };
 
+  nativeBuildInputs = [
+    setuptoolsLegacyNamespaceHook
+  ];
+
   # Check is disabled due to circular dependency of sphinx
   doCheck = false;
 
