From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.deep-translator: 1.10.1 -> 1.11.1
Date: Tue, 06 Jun 2023 21:21:40 +0000
Message-ID: <236362.patch.66340d727818@nixpkgs.nixlore.dev>
In-Reply-To: <236362@nixpkgs.nixlore.dev>
References: <236362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236362/commits/66340d727818398ee3b255de903cbfa7e22b1244
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nidhaloff/deep-translator/releases/tag/v1.11.1
---
 .../python-modules/deep-translator/default.nix      | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/deep-translator/default.nix b/pkgs/development/python-modules/deep-translator/default.nix
index 7f1604a3011d..758ea888b5f4 100644
--- a/pkgs/development/python-modules/deep-translator/default.nix
+++ b/pkgs/development/python-modules/deep-translator/default.nix
@@ -5,21 +5,26 @@
 , requests
 , click
 , pythonOlder
+, poetry-core
 }:
 
 buildPythonPackage rec {
   pname = "deep-translator";
-  version = "1.10.1";
-  format = "setuptools";
+  version = "1.11.1";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     pname = "deep_translator";
     inherit version;
-    hash = "sha256-6ZQ42rcOO+vNqTLj9ehv09MrQ/h9Zu2fi2gW2xRvHZ8=";
+    hash = "sha256-Q73sKqin8R8dUsMS9EjYXlxWDCSQb9R8wvvh4OXl6GY=";
   };
 
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
   propagatedBuildInputs = [
     beautifulsoup4
     requests
@@ -38,7 +43,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python tool to translate between different languages by using multiple translators";
     homepage = "https://deep-translator.readthedocs.io";
-    changelog = "https://github.com/nidhaloff/deep-translator/releases/tag/v1.10.0";
+    changelog = "https://github.com/nidhaloff/deep-translator/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ wolfangaukang ];
   };
