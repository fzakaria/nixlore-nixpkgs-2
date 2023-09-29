From: "Nadir Ishiguro" <nadir-yttrium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edir: 2.16 -> 2.22
Date: Fri, 29 Sep 2023 00:42:07 +0000
Message-ID: <257933.patch.4d759682dd95@nixpkgs.nixlore.dev>
In-Reply-To: <257933@nixpkgs.nixlore.dev>
References: <257933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257933/commits/4d759682dd95c44a9deea7bc093bb83b2b2fe9ae
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bulletmark/edir/releases/tag/2.22
---
 pkgs/tools/misc/edir/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/edir/default.nix b/pkgs/tools/misc/edir/default.nix
index 6252710fb735..f6934bae4995 100644
--- a/pkgs/tools/misc/edir/default.nix
+++ b/pkgs/tools/misc/edir/default.nix
@@ -2,13 +2,22 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "edir";
-  version = "2.16";
+  version = "2.22";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "ro1GZkJ6xDZcMRaWTAW/a2qhFbZAxsduvGO3C4sOI+A=";
+    sha256 = "sha256-Z4p16v0J7mgl1Av8tdUZ6vSILgbOpLHs3rWx2P7AH+E=";
   };
 
+  nativeBuildInputs = with python3Packages; [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    platformdirs
+  ];
+
   meta = with lib; {
     description = "Program to rename and remove files and directories using your editor";
     homepage = "https://github.com/bulletmark/edir";
