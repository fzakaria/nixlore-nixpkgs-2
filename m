From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Inline setuptools version
Date: Thu, 16 Mar 2023 00:04:05 +0000
Message-ID: <221394.patch.7d93691caeeb@nixpkgs.nixlore.dev>
In-Reply-To: <221394@nixpkgs.nixlore.dev>
References: <221394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221394/commits/7d93691caeeb9b772db289f955076f656d0da947
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/cc2538-bsl/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/cc2538-bsl/default.nix b/pkgs/tools/misc/cc2538-bsl/default.nix
index ffbda78cf501..77280835fe06 100644
--- a/pkgs/tools/misc/cc2538-bsl/default.nix
+++ b/pkgs/tools/misc/cc2538-bsl/default.nix
@@ -3,7 +3,6 @@
 python3Packages.buildPythonPackage rec {
   pname = "cc2538-bsl";
   version = "unstable-2022-08-03";
-  setuptoolsVersion = "0.1.dev0+g${lib.substring 0 7 src.rev}";
 
   src = fetchFromGitHub rec {
     owner = "JelmerT";
@@ -20,9 +19,7 @@ python3Packages.buildPythonPackage rec {
     python-magic
   ];
 
-  preBuild = ''
-    export SETUPTOOLS_SCM_PRETEND_VERSION="${setuptoolsVersion}"
-  '';
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.1.dev0+g${lib.substring 0 7 src.rev}";
 
   postInstall = ''
     # Remove .py from binary
