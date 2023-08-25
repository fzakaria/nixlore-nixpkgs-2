From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python311Packages.logbook: equalize content
Date: Fri, 25 Aug 2023 12:08:10 +0000
Message-ID: <251354.patch.1fa7b1e2675c@nixpkgs.nixlore.dev>
In-Reply-To: <251354@nixpkgs.nixlore.dev>
References: <251354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251354/commits/1fa7b1e2675c13b9bc13542d9829b45650d7400e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logbook/default.nix        | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/logbook/default.nix b/pkgs/development/python-modules/logbook/default.nix
index bc051df768bc2..757db7f562c7f 100644
--- a/pkgs/development/python-modules/logbook/default.nix
+++ b/pkgs/development/python-modules/logbook/default.nix
@@ -1,4 +1,11 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k, pytest, mock, brotli }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, pytest
+, mock
+, brotli
+}:
 
 buildPythonPackage rec {
   pname = "logbook";
@@ -10,9 +17,15 @@ buildPythonPackage rec {
     sha256 = "1s1gyfw621vid7qqvhddq6c3z2895ci4lq3g0r1swvpml2nm9x36";
   };
 
-  nativeCheckInputs = [ pytest ] ++ lib.optionals (!isPy3k) [ mock ];
+  nativeCheckInputs = [
+    pytest
+  ] ++ lib.optionals (!isPy3k) [
+    mock
+  ];
 
-  propagatedBuildInputs = [ brotli ];
+  propagatedBuildInputs = [
+    brotli
+  ];
 
   checkPhase = ''
     find tests -name \*.pyc -delete
