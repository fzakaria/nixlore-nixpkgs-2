From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.configobj: 5.0.6 -> 5.0.8
Date: Sun, 12 Feb 2023 13:54:45 +0000
Message-ID: <215991.patch.add68d4d3e30@nixpkgs.nixlore.dev>
In-Reply-To: <215991@nixpkgs.nixlore.dev>
References: <215991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215991/commits/add68d4d3e3017d4c46188a192ccd547c05c76b8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DiffSK/configobj/compare/refs/tags/v5.0.6...v5.0.8

Changelog: https://github.com/DiffSK/configobj/blob/v5.0.8/CHANGES.rst
---
 pkgs/development/python-modules/configobj/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/configobj/default.nix b/pkgs/development/python-modules/configobj/default.nix
index 71c60f93d01a..932e434d923d 100644
--- a/pkgs/development/python-modules/configobj/default.nix
+++ b/pkgs/development/python-modules/configobj/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "configobj";
-  version = "5.0.6";
+  version = "5.0.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "DiffSK";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-HMLYzVMnxvMpb3ORsbKy18oU/NkuRT0isK6NaUk6J3U=";
+    hash = "sha256-t3Q0FEBibkAM5PAG4fjXwNH/71RqSSDj/Mn27ri0iDU=";
   };
 
   propagatedBuildInputs = [
@@ -26,10 +26,13 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    mock
     pytestCheckHook
   ];
 
+  checkInputs = [
+    mock
+  ];
+
   pythonImportsCheck = [
     "configobj"
   ];
