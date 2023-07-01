From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pacup: cleanup, mark broken
Date: Sat, 01 Jul 2023 01:40:41 +0000
Message-ID: <240834.patch.0000004f2645@nixpkgs.nixlore.dev>
In-Reply-To: <240834@nixpkgs.nixlore.dev>
References: <240834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240834/commits/0000004f2645659e65389daf0fa8f10bbfd63f4f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/pacup/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/pacup/default.nix b/pkgs/tools/package-management/pacup/default.nix
index 288f3affe72c..de8743813796 100644
--- a/pkgs/tools/package-management/pacup/default.nix
+++ b/pkgs/tools/package-management/pacup/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchFromGitHub
-, python3
 , buildPythonApplication
 , poetry-core
 , httpx
@@ -8,6 +7,7 @@
 , typer
 , packaging
 }:
+
 buildPythonApplication rec {
   name = "pacup";
   version = "1.1.0";
@@ -20,9 +20,9 @@ buildPythonApplication rec {
     hash = "sha256-Hl/Gq/cZz4RGYKTuyDlrhATAUYEzKEuYIm0JdToN/ZY=";
   };
 
-  nativeBuildInputs = with python3; [ poetry-core ];
+  nativeBuildInputs = [ poetry-core ];
 
-  propagatedBuildInputs = with python3; [ httpx rich typer packaging ];
+  propagatedBuildInputs = [ httpx rich typer packaging ];
 
   meta = with lib; {
     description = "Help maintainers update pacscripts";
@@ -33,5 +33,6 @@ buildPythonApplication rec {
     homepage = "https://github.com/pacstall/pacup";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ zahrun ];
+    broken = true; # requires older typer version, update requires httpx 0.24.X
   };
 }
