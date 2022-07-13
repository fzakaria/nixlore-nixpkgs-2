From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pydantic: fix cross compile
Date: Wed, 13 Jul 2022 03:43:17 +0000
Message-ID: <181311.patch.640b1bb38b64@nixpkgs.nixlore.dev>
In-Reply-To: <181311@nixpkgs.nixlore.dev>
References: <181311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181311/commits/640b1bb38b64f7270b06b502c2d6eae817dddd67
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make the doc build optional, and disable for cross builds
---
 .../python-modules/pydantic/default.nix          | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index 25a5d54d529e..a1f567adcd59 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , cython
 , devtools
@@ -10,6 +11,7 @@
 , pythonOlder
 , typing-extensions
 # dependencies for building documentation.
+, withDocs ? (stdenv.hostPlatform == stdenv.buildPlatform)
 , ansi2html
 , markdown-include
 , mkdocs
@@ -25,7 +27,13 @@
 buildPythonPackage rec {
   pname = "pydantic";
   version = "1.9.0";
-  outputs = [ "out" "doc" ];
+
+  outputs = [
+    "out"
+  ] ++ lib.optionals withDocs [
+    "doc"
+  ];
+
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
@@ -41,7 +49,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cython
-
+  ] ++ lib.optionals withDocs [
     # dependencies for building documentation
     ansi2html
     markdown-include
@@ -73,12 +81,12 @@ buildPythonPackage rec {
 
   # Must include current directory into PYTHONPATH, since documentation
   # building process expects "import pydantic" to work.
-  preBuild = ''
+  preBuild = lib.optionals withDocs ''
     PYTHONPATH=$PWD:$PYTHONPATH make docs
   '';
 
   # Layout documentation in same way as "sphinxHook" does.
-  postInstall = ''
+  postInstall = lib.optionals withDocs ''
     mkdir -p $out/share/doc/$name
     mv ./site $out/share/doc/$name/html
   '';
