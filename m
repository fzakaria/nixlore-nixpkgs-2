From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytradfri: 9.0.0 -> 10.0.1
Date: Sun, 17 Apr 2022 16:53:28 +0000
Message-ID: <169079.patch.1250a05ac5ad@nixpkgs.nixlore.dev>
In-Reply-To: <169079@nixpkgs.nixlore.dev>
References: <169079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169079/commits/1250a05ac5ad0d85493cced5d981c3c1d8d08b0b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytradfri/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytradfri/default.nix b/pkgs/development/python-modules/pytradfri/default.nix
index 70f9acd0380f..d83da9714408 100644
--- a/pkgs/development/python-modules/pytradfri/default.nix
+++ b/pkgs/development/python-modules/pytradfri/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , pythonOlder
 , fetchFromGitHub
+, pydantic
 , aiocoap
 , dtlssocket
 , pytestCheckHook
@@ -9,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pytradfri";
-  version = "9.0.0";
+  version = "10.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -18,9 +19,13 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "pytradfri";
     rev = version;
-    hash = "sha256-12ol+2CnoPfkxmDGJJAkoafHGpQuWC4lh0N7lSvx2DE=";
+    hash = "sha256-pEPWKIMooEScQSzhHt0/1UPU1wXP4jbVPPOJkU48fYA=";
   };
 
+  propagatedBuildInputs = [
+    pydantic
+  ];
+
   passthru.extras-require = {
     async = [
       aiocoap
