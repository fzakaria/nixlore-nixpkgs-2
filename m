From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-httpserver: 0.3.6 -> 0.3.7
Date: Thu, 04 Feb 2021 22:08:48 +0000
Message-ID: <111966.patch.cd9e9ea67d04@nixpkgs.nixlore.dev>
In-Reply-To: <111966@nixpkgs.nixlore.dev>
References: <111966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111966/commits/cd9e9ea67d04db32bb600f92cdd0495d46fc2999
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-httpserver/default.nix    | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-httpserver/default.nix b/pkgs/development/python-modules/pytest-httpserver/default.nix
index 143d90e2f46b..f790629a29cf 100644
--- a/pkgs/development/python-modules/pytest-httpserver/default.nix
+++ b/pkgs/development/python-modules/pytest-httpserver/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , pytest-asyncio
 , pytest-cov
 , pytestCheckHook
@@ -11,22 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-httpserver";
-  version = "0.3.6";
+  version = "0.3.7";
 
   src = fetchPypi {
     pname = "pytest_httpserver";
     inherit version;
-    sha256 = "1wdhbzv6x2v4qsqwgsc5660c4lxplh9b61vfj1zqhbhs36y96vl9";
+    sha256 = "sha256-YgTcrUlwh2jz0tJdMUgjm8RcqrtpJ/oUQm3SnxUc5Z4=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "remove-pytest-runner.patch";
-      url = "https://github.com/csernazs/pytest-httpserver/commit/c9752018bc2f13d141dd52c92df75c19ea388836.patch";
-      sha256 = "0b76ywzl2gwddbqqlb662mfv5j42l88l5hffm7jbxzvqbz94mx3k";
-    })
-  ];
-
   propagatedBuildInputs = [ werkzeug ];
 
   checkInputs = [
