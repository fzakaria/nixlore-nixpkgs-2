From: "WhiteBlackGoose" <wbg@angouri.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lesscpy: 0.13.0 -> 0.15.1
Date: Tue, 21 Feb 2023 06:14:23 +0000
Message-ID: <217441.patch.e0f48fd2ea96@nixpkgs.nixlore.dev>
In-Reply-To: <217441@nixpkgs.nixlore.dev>
References: <217441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217441/commits/e0f48fd2ea96b566fd01985004cefa98a7057911
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/lesscpy/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/lesscpy/default.nix b/pkgs/development/compilers/lesscpy/default.nix
index 30429f1a9f28..b9c0fc12ded2 100644
--- a/pkgs/development/compilers/lesscpy/default.nix
+++ b/pkgs/development/compilers/lesscpy/default.nix
@@ -2,23 +2,27 @@
 
 python3Packages.buildPythonApplication rec {
   pname   = "lesscpy";
-  version = "0.13.0";
+  version = "0.15.1";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1bbjag13kawnjdn7q4flfrkd0a21rgn9ycfqsgfdmg658jsx1ipk";
+    sha256 = "sha256-EEXRepj2iGRsp1jf8lTm6cA3RWSOBRoIGwOVw7d8gkw=";
   };
 
   checkInputs = with python3Packages; [ pytestCheckHook ];
   pythonImportsCheck = [ "lesscpy" ];
   propagatedBuildInputs = with python3Packages; [ ply six ];
 
-  doCheck = false; # Really weird test failures (`nix-build-python2.css not found`)
+  nativeCheckInputs = with python3Packages; [
+    tox
+    nose
+    flake8
+  ];
 
   meta = with lib; {
     description = "Python LESS Compiler";
     homepage    = "https://github.com/lesscpy/lesscpy";
     license     = licenses.mit;
-    maintainers = with maintainers; [ s1341 ];
+    maintainers = with maintainers; [ s1341 WhiteBlackGoose ];
   };
 }
