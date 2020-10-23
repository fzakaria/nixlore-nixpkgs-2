From: "Marcos Benevides" <marcos.schonfinkel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.imutils: refactor
Date: Fri, 23 Oct 2020 23:40:42 +0000
Message-ID: <101513.patch.2f19a83ca71b@nixpkgs.nixlore.dev>
In-Reply-To: <101513@nixpkgs.nixlore.dev>
References: <101513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101513/commits/2f19a83ca71b1fe0d0296fc2966503e13c66bdf7
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imutils/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imutils/default.nix b/pkgs/development/python-modules/imutils/default.nix
index 9a0797f095f6..cd293558572b 100644
--- a/pkgs/development/python-modules/imutils/default.nix
+++ b/pkgs/development/python-modules/imutils/default.nix
@@ -2,6 +2,8 @@
 , buildPythonPackage
 , fetchPypi
 , opencv3
+, opencv4
+, withOpenCV3 ? false
 }:
 
 buildPythonPackage rec {
@@ -13,15 +15,17 @@ buildPythonPackage rec {
     sha256 = "857af6169d90e4a0a814130b9b107f5d611150ce440107e1c1233521c6fb1e2b";
   };
 
-  propagatedBuildInputs = [ opencv3 ];
+  propagatedBuildInputs = [ (if withOpenCV3 then opencv3 else opencv4) ];
 
   # no tests
   doCheck = false;
 
+  pythonImportsCheck = [ "imutils" ];
+
   meta = with stdenv.lib; {
     homepage = "https://github.com/jrosebr1/imutils";
     description = "A series of convenience functions to make basic image processing functions";
     license = licenses.mit;
-    maintainers = [ maintainers.costrouc ];
+    maintainers = with maintainers; [ costrouc mtrsk ];
   };
 }
