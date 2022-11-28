From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] devpi-server: don't depend on pytest-flake8
Date: Mon, 28 Nov 2022 00:31:56 +0000
Message-ID: <203378.patch.338fe74d81b0@nixpkgs.nixlore.dev>
In-Reply-To: <203378@nixpkgs.nixlore.dev>
References: <203378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203378/commits/338fe74d81b097f7582fd79b15a28476cd7cbee6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpi-server/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
index 9d3d1b71aa9d..e774b554dc06 100644
--- a/pkgs/development/tools/devpi-server/default.nix
+++ b/pkgs/development/tools/devpi-server/default.nix
@@ -12,7 +12,6 @@
 , platformdirs
 , pluggy
 , pyramid
-, pytest-flake8
 , pytestCheckHook
 , repoze_lru
 , setuptools
@@ -37,6 +36,11 @@ buildPythonApplication rec {
 
   sourceRoot = "source/server";
 
+  postPatch = ''
+    substituteInPlace tox.ini \
+      --replace "--flake8" ""
+  '';
+
   propagatedBuildInputs = [
     aiohttp
     appdirs
@@ -58,7 +62,6 @@ buildPythonApplication rec {
   checkInputs = [
     beautifulsoup4
     nginx
-    pytest-flake8
     pytestCheckHook
     webtest
   ];
