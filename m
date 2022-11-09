From: "Ricardo Steijn" <ricardo.steijn97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.junitparser: 1.4.1 -> 2.8.0
Date: Wed, 09 Nov 2022 22:40:56 +0000
Message-ID: <200443.patch.2ff5b45f7fcd@nixpkgs.nixlore.dev>
In-Reply-To: <200443@nixpkgs.nixlore.dev>
References: <200443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200443/commits/2ff5b45f7fcd59a5c27af39cd473515faeee286e
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/junitparser/default.nix    | 24 ++++++++-----------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/junitparser/default.nix b/pkgs/development/python-modules/junitparser/default.nix
index 3a712251fc5d..0fa8e85b9142 100644
--- a/pkgs/development/python-modules/junitparser/default.nix
+++ b/pkgs/development/python-modules/junitparser/default.nix
@@ -1,31 +1,27 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
+, fetchPypi
 , future
-, python
 }:
 
 buildPythonPackage rec {
   pname = "junitparser";
-  version = "1.4.1";
+  version = "2.8.0";
 
-  src = fetchFromGitHub {
-    owner = "gastlygem";
-    repo = pname;
-    rev = version;
-    sha256 = "16xwayr0rbp7xdg7bzmyf8s7al0dhkbmkcnil66ax7r8bznp5lmp";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-qNQpCrn7k/IBXg2+9h75O36hEOmQmQh6RT9VyOFIGt8=";
   };
 
   propagatedBuildInputs = [ future ];
 
-  checkPhase = ''
-    ${python.interpreter} test.py
-  '';
+  # Pypi release does not include the tests folder
+  doCheck = false;
 
   meta = with lib; {
-    description = "A JUnit/xUnit Result XML Parser";
+    description = "Manipulates JUnit/xUnit Result XML files";
     license = licenses.asl20;
-    homepage = "https://github.com/gastlygem/junitparser";
+    homepage = "https://github.com/weiwei/junitparser";
     maintainers = with maintainers; [ multun ];
   };
-}
+}
\ No newline at end of file
