From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.automx2: 2022.1 -> unstable-2023-08-23
Date: Fri, 15 Sep 2023 20:14:56 +0000
Message-ID: <255353.patch.1ecd07570098@nixpkgs.nixlore.dev>
In-Reply-To: <255353@nixpkgs.nixlore.dev>
References: <255353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255353/commits/1ecd07570098ad5b18efcdf4fb3a5d7667d279ed
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/automx2/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
index 6833cf23411f..e4661b021ebe 100644
--- a/pkgs/development/python-modules/automx2/default.nix
+++ b/pkgs/development/python-modules/automx2/default.nix
@@ -1,21 +1,24 @@
 { lib
 , buildPythonPackage
 , pythonOlder
-, fetchPypi
+, fetchFromGitHub
 , flask
 , flask-migrate
 , ldap3
+, pytestCheckHook
 }:
 buildPythonPackage rec {
   pname = "automx2";
-  version = "2022.1";
+  version = "unstable-2023-08-23";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-My0YT5FLYjXSRKC0oUYNybewv6CIKr93tqMZ2fYY+5I=";
+  src = fetchFromGitHub {
+    owner = "rseichter";
+    repo = pname;
+    rev = "f3e3fc8e769c3799361001d51b7d9335a6a9d1a8";
+    hash = "sha256-NkeazjjGDYUXfoydvEfww6e7SkSZ8rMRlML+oOaf374=";
   };
 
   propagatedBuildInputs = [
@@ -24,6 +27,7 @@ buildPythonPackage rec {
     ldap3
   ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
   pythonImportsCheck = [ "automx2" ];
 
   meta = with lib; {
