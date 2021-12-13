From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-randomly: 3.10.1 -> 3.10.3
Date: Mon, 13 Dec 2021 15:47:23 +0000
Message-ID: <150555.patch.42a3a7d1aa1c@nixpkgs.nixlore.dev>
In-Reply-To: <150555@nixpkgs.nixlore.dev>
References: <150555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150555/commits/42a3a7d1aa1ce67eb1fb57d77873488ecba1c5f8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pytest-dev/pytest-randomly/blob/3.10.3/HISTORY.rst
---
 pkgs/development/python-modules/pytest-randomly/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-randomly/default.nix b/pkgs/development/python-modules/pytest-randomly/default.nix
index 734e0e64b31d..e2cc8db5ffca 100644
--- a/pkgs/development/python-modules/pytest-randomly/default.nix
+++ b/pkgs/development/python-modules/pytest-randomly/default.nix
@@ -5,7 +5,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-randomly";
-  version = "3.10.1";
+  version = "3.10.3";
 
   disabled = pythonOlder "3.6";
 
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     repo = pname;
     owner = "pytest-dev";
     rev = version;
-    sha256 = "10z7hsr8yd80sf5113i61p0g1c0nqkx7p4xi19v3d133f6vjbh3k";
+    sha256 = "0xw0xkk568za10y6r31my0qg378njklm5272sfcrvksnj4r2k1in";
   };
 
   propagatedBuildInputs = lib.optionals (pythonOlder "3.10") [
@@ -31,6 +31,8 @@ buildPythonPackage rec {
   # needs special invocation, copied from tox.ini
   pytestFlagsArray = [ "-p" "no:randomly" ];
 
+  pythonImportsCheck = [ "pytest_randomly" ];
+
   meta = with lib; {
     description = "Pytest plugin to randomly order tests and control random.seed";
     homepage = "https://github.com/pytest-dev/pytest-randomly";
