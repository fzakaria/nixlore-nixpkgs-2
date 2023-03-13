From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell-genie: 0.2.6 -> 0.2.8
Date: Mon, 13 Mar 2023 21:48:10 +0000
Message-ID: <221076.patch.c1b5b438f1dd@nixpkgs.nixlore.dev>
In-Reply-To: <221076@nixpkgs.nixlore.dev>
References: <221076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221076/commits/c1b5b438f1dd9ff907d6a0c979537f404ea3f174
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/shell-genie/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/shell-genie/default.nix b/pkgs/applications/misc/shell-genie/default.nix
index d800a24ead2f..4bb4c439d7b9 100644
--- a/pkgs/applications/misc/shell-genie/default.nix
+++ b/pkgs/applications/misc/shell-genie/default.nix
@@ -1,20 +1,19 @@
 { lib
 , python3
 , fetchFromGitHub
-, poetry
 }:
 
 with python3.pkgs;
 
 buildPythonPackage rec {
   pname = "shell-genie";
-  version = "0.2.6";
+  version = "0.2.8";
   format = "pyproject";
 
   src = fetchPypi {
     pname = "shell_genie";
     inherit version;
-    hash = "sha256-MgQFHsBXrihfWBB/cz45ITf8oJG2gSenf1wzdbrAbjw=";
+    hash = "sha256-6miqTjiGLK7r6evfchwuAXTHj+JwoH/CqgRoa5+jDJI=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +27,7 @@ buildPythonPackage rec {
     rich
     shellingham
     typer
-  ];
+  ] ++ typer.optional-dependencies.all;
 
   # No tests available
   doCheck = false;
