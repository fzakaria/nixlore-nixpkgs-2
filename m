From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3.pkgs.cvxpy: add build dependencies and fix constraints
Date: Tue, 01 Aug 2023 09:33:40 +0000
Message-ID: <246529.patch.88d70d886fdf@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/88d70d886fdf9a1668591a83b4c7710661edc4c8
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cvxpy/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
index 5820914737ca..e503a64d596d 100644
--- a/pkgs/development/python-modules/cvxpy/default.nix
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -11,6 +11,7 @@
 , scipy
 , scs
 , setuptools
+, wheel
 , useOpenmp ? (!stdenv.isDarwin)
 }:
 
@@ -26,6 +27,10 @@ buildPythonPackage rec {
     hash = "sha256-C2heUEDxmfPXA/MPXSLR+GVZdiNFUVPR3ddwJFrvCXU=";
   };
 
+  nativeBuildInputs = [
+    wheel
+  ];
+
   propagatedBuildInputs = [
     cvxopt
     ecos
@@ -36,6 +41,11 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pypaBuildFlags = [
+    # needed until numpy constraint is updated upstream
+    "--skip-dependency-check"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
