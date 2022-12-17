From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.dockerfile-parse: add changelog to meta
Date: Sat, 17 Dec 2022 11:57:54 +0000
Message-ID: <206524.patch.80d60e2ee20e@nixpkgs.nixlore.dev>
In-Reply-To: <206524@nixpkgs.nixlore.dev>
References: <206524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206524/commits/80d60e2ee20e7ec912acf84d4ce1dd2a2025d57b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/dockerfile-parse/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dockerfile-parse/default.nix b/pkgs/development/python-modules/dockerfile-parse/default.nix
index 891d862d614f..846e85fed33f 100644
--- a/pkgs/development/python-modules/dockerfile-parse/default.nix
+++ b/pkgs/development/python-modules/dockerfile-parse/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, six
 , pytestCheckHook
 , pythonOlder
 }:
@@ -18,10 +17,6 @@ buildPythonPackage rec {
     hash = "sha256-If59UQZC8rYamZ1Fw9l0X5UOEf5rokl1Vbj2N4K3jkU=";
   };
 
-  propagatedBuildInputs = [
-    six
-  ];
-
   checkInputs = [
     pytestCheckHook
   ];
@@ -38,6 +33,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library for parsing Dockerfile files";
     homepage = "https://github.com/DBuildService/dockerfile-parse";
+    changelog = "https://github.com/containerbuildsystem/dockerfile-parse/releases/tag/${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ leenaars ];
   };
