From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.tubeup: use pythonRelaxDepsHook
Date: Mon, 29 May 2023 00:48:14 +0000
Message-ID: <234709.patch.ac38c4d5d0c9@nixpkgs.nixlore.dev>
In-Reply-To: <234709@nixpkgs.nixlore.dev>
References: <234709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234709/commits/ac38c4d5d0c9a0a6cf279fcdb04f022cc1bddba7
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tubeup/default.nix            | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tubeup/default.nix b/pkgs/development/python-modules/tubeup/default.nix
index 5ccdde29ac7f..f060521da90d 100644
--- a/pkgs/development/python-modules/tubeup/default.nix
+++ b/pkgs/development/python-modules/tubeup/default.nix
@@ -6,6 +6,7 @@
 , docopt
 , pythonOlder
 , urllib3
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
@@ -20,12 +21,9 @@ buildPythonPackage rec {
     sha256 = "sha256-wsYap8OspTPW3BBtFF3a2oyRgmu3W/dywbkFuNjvzhg=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "internetarchive==3.0.2" "internetarchive" \
-      --replace "urllib3==1.26.13" "urllib3" \
-      --replace "docopt==0.6.2" "docopt"
-  '';
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
 
   propagatedBuildInputs = [
     internetarchive
@@ -34,6 +32,12 @@ buildPythonPackage rec {
     yt-dlp
   ];
 
+  pythonRelaxDeps = [
+    "internetarchive"
+    "urllib3"
+    "docopt"
+  ];
+
   pythonImportsCheck = [
     "tubeup"
   ];
