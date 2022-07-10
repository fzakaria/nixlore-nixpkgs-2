From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.versioningit: move patching to postPatch
Date: Sun, 10 Jul 2022 02:19:58 +0000
Message-ID: <180910.patch.453efa3153cc@nixpkgs.nixlore.dev>
In-Reply-To: <180910@nixpkgs.nixlore.dev>
References: <180910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180910/commits/453efa3153cc5ce9b782b45861abba60876db10f
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/versioningit/default.nix        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
index 74cccb73cb5b..5f058d5f1b15 100644
--- a/pkgs/development/python-modules/versioningit/default.nix
+++ b/pkgs/development/python-modules/versioningit/default.nix
@@ -25,6 +25,13 @@ buildPythonPackage rec {
     hash = "sha256-gJfiYNm99nZYW9gTO/e1//rDeox2KWJVtC2Gy1EqsuM=";
   };
 
+  postPatch = ''
+    substituteInPlace tox.ini \
+      --replace "--cov=versioningit" "" \
+      --replace "--cov-config=tox.ini" "" \
+      --replace "--no-cov-on-fail" ""
+  '';
+
   propagatedBuildInputs = [
     packaging
     setuptools
@@ -47,13 +54,6 @@ buildPythonPackage rec {
     "test_editable_mode"
   ];
 
-  preCheck = ''
-    substituteInPlace tox.ini \
-      --replace "--cov=versioningit" "" \
-      --replace "--cov-config=tox.ini" "" \
-      --replace "--no-cov-on-fail" ""
-  '';
-
   pythonImportsCheck = [
     "versioningit"
   ];
