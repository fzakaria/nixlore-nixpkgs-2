From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python310Packages.rich: 13.0.0 -> 13.3.0
Date: Sun, 01 Jan 2023 09:48:04 +0000
Message-ID: <208594.patch.45d8a777b87b@nixpkgs.nixlore.dev>
In-Reply-To: <208594@nixpkgs.nixlore.dev>
References: <208594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208594/commits/45d8a777b87b0ccaf6d59929f0259c216f771999
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes pygments compatibility
https://github.com/Textualize/rich/blob/HEAD/CHANGELOG.md
---
 pkgs/development/python-modules/rich/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
index 80110a6998fa..68ba22087b38 100644
--- a/pkgs/development/python-modules/rich/default.nix
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
-, commonmark
+, markdown-it-py
 , poetry-core
 , pygments
 , typing-extensions
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "rich";
-  version = "13.0.0";
+  version = "13.3.0";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
@@ -25,13 +25,13 @@ buildPythonPackage rec {
     owner = "Textualize";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-Mc2ZTpn2cPGXIBblwwukJGiD8etdVi8ag9Xb77gG62A=";
+    hash = "sha256-0bE3I3xuPIkBjKcHvXJhdPa4Kg+B7ByKUPJohgh9tHk=";
   };
 
   nativeBuildInputs = [ poetry-core ];
 
   propagatedBuildInputs = [
-    commonmark
+    markdown-it-py
     pygments
   ] ++ lib.optionals (pythonOlder "3.9") [
     typing-extensions
