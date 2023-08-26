From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.aioaseko: 0.1.0 -> 0.1.1
Date: Sat, 26 Aug 2023 21:31:12 +0000
Message-ID: <251674.patch.cc85ec87da06@nixpkgs.nixlore.dev>
In-Reply-To: <251674@nixpkgs.nixlore.dev>
References: <251674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251674/commits/cc85ec87da069dd5e7fb7e584767cee5181a341a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/milanmeu/aioaseko/compare/refs/tags/v0.1.0...v0.1.1

Changelog: https://github.com/milanmeu/aioaseko/releases/tag/v0.1.1
---
 .../python-modules/aioaseko/default.nix            | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/aioaseko/default.nix b/pkgs/development/python-modules/aioaseko/default.nix
index e1781a9bf324a..beea7e05a7505 100644
--- a/pkgs/development/python-modules/aioaseko/default.nix
+++ b/pkgs/development/python-modules/aioaseko/default.nix
@@ -2,7 +2,6 @@
 , aiohttp
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
 , pythonOlder
 , setuptools
 , pyjwt
@@ -10,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "aioaseko";
-  version = "0.1.0";
+  version = "0.1.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -19,18 +18,9 @@ buildPythonPackage rec {
     owner = "milanmeu";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-RgIwA5/W7qtgI9ZTF4oDPuzSc+r04ZV3JOaNNFjS0pU=";
+    hash = "sha256-bjPl0yrRaTIEEuPV8NbWu2hx/es5bcu2tDBZV+95fUc=";
   };
 
-  patches = [
-    # Remove time, https://github.com/milanmeu/aioaseko/pull/6
-    (fetchpatch {
-      name = "remove-time.patch";
-      url = "https://github.com/milanmeu/aioaseko/commit/07d7ca43a2edd060e95a64737f072d98ba938484.patch";
-      hash = "sha256-67QaqSy5mGY/22jWHOkymr0pFoiizVQAXlrqXRb3tG0=";
-    })
-  ];
-
   nativeBuildInputs = [
     setuptools
   ];
