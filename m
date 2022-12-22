From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python3Packages.emborg: add changelog to meta
Date: Thu, 22 Dec 2022 01:06:15 +0000
Message-ID: <207188.patch.b29c7906f8a0@nixpkgs.nixlore.dev>
In-Reply-To: <207188@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188/commits/b29c7906f8a0bd70166a9680a320e6dddc94519d
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
---
 .../python-modules/emborg/default.nix         | 30 ++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/emborg/default.nix b/pkgs/development/python-modules/emborg/default.nix
index 98b5f6158515..d2e69f06c605 100644
--- a/pkgs/development/python-modules/emborg/default.nix
+++ b/pkgs/development/python-modules/emborg/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , fetchpatch
 , pytestCheckHook
+, pythonOlder
 , borgbackup
 , appdirs
 , arrow
@@ -19,23 +20,17 @@
 buildPythonPackage rec {
   pname = "emborg";
   version = "1.34";
+  format = "flit";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "KenKundert";
     repo = "emborg";
     rev = "v${version}";
-    sha256 = "sha256-bnlELPZzTU9KyVsz5Q0aW9xWvVrgwpowQrjkQvX844g=";
+    hash = "sha256-bnlELPZzTU9KyVsz5Q0aW9xWvVrgwpowQrjkQvX844g=";
   };
 
-  format = "flit";
-  checkInputs = [
-    nestedtext
-    parametrize-from-file
-    pytestCheckHook
-    shlib
-    voluptuous
-    borgbackup
-  ];
   propagatedBuildInputs = [
     appdirs
     arrow
@@ -45,8 +40,18 @@ buildPythonPackage rec {
     requests
   ];
 
+  checkInputs = [
+    nestedtext
+    parametrize-from-file
+    pytestCheckHook
+    shlib
+    voluptuous
+    borgbackup
+  ];
+
   # this disables testing fuse mounts
   MISSING_DEPENDENCIES = "fuse";
+
   postPatch = ''
     patchShebangs .
   '';
@@ -59,9 +64,14 @@ buildPythonPackage rec {
     })
   ];
 
+  pythonImportsCheck = [
+    "emborg"
+  ];
+
   meta = with lib; {
     description = "Interactive command line interface to Borg Backup";
     homepage = "https://github.com/KenKundert/emborg";
+    changelog = "https://github.com/KenKundert/emborg/releases/tag/v${version}";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ jpetrucciani ];
   };
