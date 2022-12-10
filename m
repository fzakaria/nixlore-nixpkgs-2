From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.backports-datetime-fromisoformat: 1.0.0 -> 2.0.0
Date: Sat, 10 Dec 2022 09:52:42 +0000
Message-ID: <205430.patch.ec0029965cb9@nixpkgs.nixlore.dev>
In-Reply-To: <205430@nixpkgs.nixlore.dev>
References: <205430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205430/commits/ec0029965cb9274eb69d5bb1f67a253db48b28d7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/movermeyer/backports.datetime_fromisoformat/releases/tag/v2.0.0
---
 .../default.nix                               | 31 +++++++++++++------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/backports-datetime-fromisoformat/default.nix b/pkgs/development/python-modules/backports-datetime-fromisoformat/default.nix
index 7db161b86110..40014adb9088 100644
--- a/pkgs/development/python-modules/backports-datetime-fromisoformat/default.nix
+++ b/pkgs/development/python-modules/backports-datetime-fromisoformat/default.nix
@@ -1,21 +1,34 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytz
+, unittestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "backports-datetime-fromisoformat";
-  version = "1.0.0";
+  version = "2.0.0";
+  format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0p0gyhfqq6gssf3prsy0pcfq5w0wx2w3pcjqbwx3imvc92ls4xwm";
+  src = fetchFromGitHub {
+    owner = "movermeyer";
+    repo = "backports.datetime_fromisoformat";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-aHF3E/fLN+j/T4W9lvuVSMy6iRSEn+ARWmL01rY+ixs=";
   };
 
-  # no tests in pypi package
-  doCheck = false;
+  checkInputs = [
+    pytz
+    unittestCheckHook
+  ];
 
-  pythonImportsCheck = [ "backports.datetime_fromisoformat" ];
+  pythonImportsCheck = [
+    "backports.datetime_fromisoformat"
+  ];
 
   meta = with lib; {
-    description = "Backport of Python 3.7's datetime.fromisoformat";
+    changelog = "https://github.com/movermeyer/backports.datetime_fromisoformat/releases/tag/v${version}";
+    description = "Backport of Python 3.11's datetime.fromisoformat";
     homepage = "https://github.com/movermeyer/backports.datetime_fromisoformat";
     license = licenses.mit;
     maintainers = with maintainers; [ SuperSandro2000 ];
