From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_python3Packages.Rtree:_0.9.7_=E2=86=92_1.0.0?=
Date: Thu, 02 Jun 2022 16:52:17 +0000
Message-ID: <175966.patch.c36f3b39b83b@nixpkgs.nixlore.dev>
In-Reply-To: <175966@nixpkgs.nixlore.dev>
References: <175966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175966/commits/c36f3b39b83ba281971455636b941e4ef94a6f4b
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Rtree/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/Rtree/default.nix b/pkgs/development/python-modules/Rtree/default.nix
index eb4dae8e3aa2..f426172edea8 100644
--- a/pkgs/development/python-modules/Rtree/default.nix
+++ b/pkgs/development/python-modules/Rtree/default.nix
@@ -4,23 +4,25 @@
   fetchPypi,
   libspatialindex,
   numpy,
-  pytestCheckHook
+  pytestCheckHook,
+  pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "Rtree";
-  version = "0.9.7";
+  version = "1.0.0";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "be8772ca34699a9ad3fb4cfe2cfb6629854e453c10b3328039301bbfc128ca3e";
+    sha256 = "sha256-0Eg0ghITRrCTuaQlGNQPkhrfRFkVt66jB+smdoyDloI=";
   };
 
   buildInputs = [ libspatialindex ];
 
   patchPhase = ''
     substituteInPlace rtree/finder.py --replace \
-      "find_library('spatialindex_c')" "'${libspatialindex}/lib/libspatialindex_c${stdenv.hostPlatform.extensions.sharedLibrary}'"
+      'find_library("spatialindex_c")' '"${libspatialindex}/lib/libspatialindex_c${stdenv.hostPlatform.extensions.sharedLibrary}"'
   '';
 
   checkInputs = [
