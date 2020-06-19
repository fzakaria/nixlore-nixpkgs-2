From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coveralls: 1.9.2 -> 2.0.0
Date: Fri, 19 Jun 2020 05:41:07 +0000
Message-ID: <91078.patch.ebb68cdc03a0@nixpkgs.nixlore.dev>
In-Reply-To: <91078@nixpkgs.nixlore.dev>
References: <91078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91078/commits/ebb68cdc03a091bb928cb9d9414cdacbc44c6925
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coveralls/default.nix | 6 ++----
 pkgs/top-level/python-packages.nix                    | 2 +-
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/coveralls/default.nix b/pkgs/development/python-modules/coveralls/default.nix
index 96f3782ab8d0..3184b2662805 100644
--- a/pkgs/development/python-modules/coveralls/default.nix
+++ b/pkgs/development/python-modules/coveralls/default.nix
@@ -16,12 +16,12 @@
 buildPythonPackage rec {
   pname = "coveralls";
   name = "${pname}-python-${version}";
-  version = "1.9.2";
+  version = "2.0.0";
 
   # wanted by tests
   src = fetchPypi {
     inherit pname version;
-    sha256 = "8e3315e8620bb6b3c6f3179a75f498e7179c93b3ddc440352404f941b1f70524";
+    sha256 = "1d82hs79vjpa6ydgqyhlb0kmywhpzsmwq5mk1lzx0lwhsknza4yj";
   };
 
   checkInputs = [
@@ -54,5 +54,3 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
   };
 }
-
-
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 331f7292b930..5e8ac3d0502d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2318,7 +2318,7 @@ in {
 
   coreschema = callPackage ../development/python-modules/coreschema { };
 
-  coveralls = callPackage ../development/python-modules/coveralls { };
+  coveralls = disabledIf (pythonOlder "3.5") (callPackage ../development/python-modules/coveralls { });
 
   coverage = callPackage ../development/python-modules/coverage { };
 
