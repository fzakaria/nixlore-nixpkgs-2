From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] devpi-client: don't depend on pytest-flake8
Date: Mon, 28 Nov 2022 00:31:57 +0000
Message-ID: <203378.patch.c3737e1ec4f4@nixpkgs.nixlore.dev>
In-Reply-To: <203378@nixpkgs.nixlore.dev>
References: <203378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203378/commits/c3737e1ec4f46400e85161e7deee9036c189bd3c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpi-client/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
index 863336257251..b308d8a48c3c 100644
--- a/pkgs/development/tools/devpi-client/default.nix
+++ b/pkgs/development/tools/devpi-client/default.nix
@@ -13,7 +13,6 @@
 , pluggy
 , py
 , pytestCheckHook
-, pytest-flake8
 , setuptools
 , sphinx
 , tox
@@ -30,6 +29,11 @@ buildPythonApplication rec {
     hash = "sha256-Ni6ybpUTankkkYYcwnKNFKYwmp1MTxOnucPm/TneWOw=";
   };
 
+  postPatch = ''
+    substituteInPlace tox.ini \
+      --replace "--flake8" ""
+  '';
+
   buildInputs = [
     glibcLocales
   ];
@@ -50,7 +54,6 @@ buildPythonApplication rec {
     mercurial
     mock
     pytestCheckHook
-    pytest-flake8
     sphinx
     tox
     webtest
