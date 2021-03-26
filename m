From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.apptools: add prerequisite
Date: Fri, 26 Mar 2021 18:43:48 +0000
Message-ID: <117719.patch.cfd96284abf6@nixpkgs.nixlore.dev>
In-Reply-To: <117719@nixpkgs.nixlore.dev>
References: <117719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117719/commits/cfd96284abf6ea3fabf4c25bda82dd25a4019507
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apptools/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apptools/default.nix b/pkgs/development/python-modules/apptools/default.nix
index a6bb05840183..d44a3c5fd425 100644
--- a/pkgs/development/python-modules/apptools/default.nix
+++ b/pkgs/development/python-modules/apptools/default.nix
@@ -1,7 +1,7 @@
 { lib, fetchPypi, buildPythonPackage
 , configobj, six, traitsui
 , pytestCheckHook, tables, pandas
-, pythonOlder, importlib-resources
+, importlib-resources
 }:
 
 buildPythonPackage rec {
@@ -17,7 +17,6 @@ buildPythonPackage rec {
     configobj
     six
     traitsui
-  ] ++ lib.optionals (pythonOlder "3.9") [
     importlib-resources
   ];
 
