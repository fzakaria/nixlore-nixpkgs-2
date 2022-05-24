From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.readability-lxml: run tests
Date: Tue, 24 May 2022 03:57:58 +0000
Message-ID: <174225.patch.2c5a0e07a971@nixpkgs.nixlore.dev>
In-Reply-To: <174225@nixpkgs.nixlore.dev>
References: <174225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174225/commits/2c5a0e07a97193816f4306261bf2ed3908eaf9ce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/readability-lxml/default.nix  | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/readability-lxml/default.nix b/pkgs/development/python-modules/readability-lxml/default.nix
index e012bf75fe58..8313b63d37e1 100644
--- a/pkgs/development/python-modules/readability-lxml/default.nix
+++ b/pkgs/development/python-modules/readability-lxml/default.nix
@@ -1,19 +1,22 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pytestCheckHook
 , chardet
 , cssselect
 , lxml
+, timeout-decorator
 }:
 
 buildPythonPackage rec {
   pname = "readability-lxml";
   version = "0.8.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-5R/qVrWQmq+IbTB9SOeeCWKTJVr6Vnt9CLypTSWxpOE=";
+  src = fetchFromGitHub {
+    owner = "buriy";
+    repo = "python-readability";
+    rev = "v${version}";
+    hash = "sha256-MKdQRety24qOG9xgIdaCJ72XEImP42SlMG6tC7bwzo4=";
   };
 
   propagatedBuildInputs = [ chardet cssselect lxml ];
@@ -22,7 +25,10 @@ buildPythonPackage rec {
     substituteInPlace setup.py --replace 'sys.platform == "darwin"' "False"
   '';
 
-  doCheck = false;
+  checkInputs = [
+    pytestCheckHook
+    timeout-decorator
+  ];
 
   meta = with lib; {
     description = "Fast python port of arc90's readability tool";
