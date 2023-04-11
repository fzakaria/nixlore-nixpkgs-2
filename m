From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pythonegardia: 1.0.51 -> 1.0.52
Date: Tue, 11 Apr 2023 19:45:31 +0000
Message-ID: <225799.patch.d02debc0fab3@nixpkgs.nixlore.dev>
In-Reply-To: <225799@nixpkgs.nixlore.dev>
References: <225799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225799/commits/d02debc0fab3d870b34d987260850d59e485c856
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jeroenterheerdt/python-egardia/compare/refs/tags/v1.0.51...v1.0.52

Changelog: https://github.com/jeroenterheerdt/python-egardia/releases/tag/v1.0.52
---
 .../python-modules/pythonegardia/default.nix    | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pythonegardia/default.nix b/pkgs/development/python-modules/pythonegardia/default.nix
index 7ce66f221fb2..1affca4ca65f 100644
--- a/pkgs/development/python-modules/pythonegardia/default.nix
+++ b/pkgs/development/python-modules/pythonegardia/default.nix
@@ -1,14 +1,13 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , requests
 , pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pythonegardia";
-  version = "1.0.51";
+  version = "1.0.52";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -16,23 +15,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jeroenterheerdt";
     repo = "python-egardia";
-    rev = "v${version}";
-    sha256 = "7HindS++jcV3GRn/SKoTMpVOchOnLojy/TY0HZjtyD8=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-lQ/7tH74MllwFe2kF5OcYSb4rQd+yJU1W6ztG4Z6Y0U=";
   };
 
   propagatedBuildInputs = [
     requests
   ];
 
-  patches = [
-    # Adjust search path, https://github.com/jeroenterheerdt/python-egardia/pull/33
-    (fetchpatch {
-      name = "search-path.patch";
-      url = "https://github.com/jeroenterheerdt/python-egardia/commit/6b7bf5b7b2211e3557e0f438586b9d03b9bae440.patch";
-      sha256 = "wUSfmF0SrKCITQJJsHgkGgPZFouaB/zbVqupK6fARHY=";
-    })
-  ];
-
   # Project has no tests, only two test file for manual interaction
   doCheck = false;
 
@@ -43,6 +33,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python interface with Egardia/Woonveilig alarms";
     homepage = "https://github.com/jeroenterheerdt/python-egardia";
+    changelog = "https://github.com/jeroenterheerdt/python-egardia/releases/tag/v${version}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
   };
