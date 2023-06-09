From: "rayanpiro" <rubensangria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.dagger-io: init at 0.6.1
Date: Fri, 09 Jun 2023 20:12:47 +0000
Message-ID: <236916.patch.2d49af0fcdf4@nixpkgs.nixlore.dev>
In-Reply-To: <236916@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916/commits/2d49af0fcdf42943d9761c4f0a2412ba8140312a
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dagger-io/default.nix      | 75 ++++++++++---------
 1 file changed, 38 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
index 38ac7c61fc12..2dd633685aa4 100644
--- a/pkgs/development/python-modules/dagger-io/default.nix
+++ b/pkgs/development/python-modules/dagger-io/default.nix
@@ -1,28 +1,23 @@
-# pkgs = import (fetchTarball {
-# 	url = "https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz";
-# 	sha256 = "sha256:0s4hvb6zgbi3nqnh2r4q129q4672fv65cy02mxchddz7p5hg5sma";
-# }) {};
-
-{
-buildPythonPackage,
-fetchFromGitHub,
-pythonOlder,
-poetry-core,
-anyio,
-attrs,
-cattrs,
-graphql-core,
-gql,
-httpx,
-beartype,
-platformdirs,
-typing-extensions,
-rich,
-typer,
-strawberry-graphql,
-shellingham,
-colorama,
-} :
+{ lib
+, anyio
+, attrs
+, beartype
+, buildPythonPackage
+, cattrs
+, colorama
+, fetchFromGitHub
+, gql
+, graphql-core
+, httpx
+, platformdirs
+, poetry-core
+, pythonOlder
+, rich
+, shellingham
+, strawberry-graphql
+, typer
+, typing-extensions
+}:
 
 buildPythonPackage rec {
   pname = "dagger-io";
@@ -30,31 +25,37 @@ buildPythonPackage rec {
   format = "pyproject";
 
   disabled = pythonOlder "3.10";
-  
-  src = fetchFromGitHub
-    {
+
+  src = fetchFromGitHub {
       owner = "dagger";
       repo = "dagger";
       rev = version;
       sha256 = "sha256-9QQ6aDCkTWNq5KOSGF6FH6UQrOYa51ctW3CMcGrCJAQ=";
-    } + "/sdk/python";
-  doCheck = false;
+  } + "/sdk/python";
 
   propagatedBuildInputs = [
-    poetry-core
     anyio
     attrs
+    beartype
     cattrs
-    graphql-core
+    colorama
     gql
+    graphql-core
     httpx
-    beartype
     platformdirs
-    typing-extensions
+    poetry-core
     rich
-    typer
-    strawberry-graphql
     shellingham
-    colorama
+    strawberry-graphql
+    typer
+    typing-extensions
   ];
+  meta = with lib; {
+    description = "Dagger is a programmable CI/CD engine that runs your pipelines in containers.";
+    homepage = "https://github.com/dagger/dagger";
+    changelog = "https://github.com/dagger/dagger/releases/tag/${version}";
+    license = licenses.asl20 ;
+    # Just commented until I got into maintainers-list.
+    # maintainers = with maintainers; [ rayanpiro ];
+  };
 }
