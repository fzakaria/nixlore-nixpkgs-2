From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.flask-autoindex: mark as broken
Date: Fri, 24 Feb 2023 10:42:40 +0000
Message-ID: <218001.patch.c7708e48490f@nixpkgs.nixlore.dev>
In-Reply-To: <218001@nixpkgs.nixlore.dev>
References: <218001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218001/commits/c7708e48490f6aacb2e6b2368380d0c515823491
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test suite fails with current Flask
https://github.com/general03/flask-autoindex/issues/67
---
 .../python-modules/flask-autoindex/default.nix           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/flask-autoindex/default.nix b/pkgs/development/python-modules/flask-autoindex/default.nix
index 5ca5f21e2eb7..c8e14eaf35e3 100644
--- a/pkgs/development/python-modules/flask-autoindex/default.nix
+++ b/pkgs/development/python-modules/flask-autoindex/default.nix
@@ -3,7 +3,9 @@
 , fetchPypi
 , flask
 , flask-silk
+, future
 , pythonOlder
+, unittestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -22,6 +24,11 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     flask
     flask-silk
+    future
+  ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
   ];
 
   pythonImportsCheck = [
@@ -38,5 +45,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/general03/flask-autoindex/blob/v${version}/CHANGELOG.md";
     license = licenses.bsd2;
     maintainers = teams.sage.members;
+    # https://github.com/general03/flask-autoindex/issues/67
+    broken = true;
   };
 }
