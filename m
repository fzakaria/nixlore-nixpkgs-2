From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] arangodb: no warning when defaulting target arch
Date: Fri, 11 Aug 2023 18:32:10 +0000
Message-ID: <248568.patch.e1124a5911f1@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/e1124a5911f1f325e3e221a9880960c2f2895808
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index 7db4c434cdf0..c4498087da36 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -18,26 +18,19 @@
 }:
 
 let
-  pname = "arangodb";
-
-  default_arch =
-    if gcc10Stdenv.isx86_64
+  defaultTargetArchitecture =
+    if gcc10Stdenv.targetPlatform.isx86
     then "haswell"
-    else if gcc10Stdenv.isAarch64
-    then "zen"
-    else "none";
+    else "core";
 
-  target_arch =
+  targetArch =
     if isNull targetArchitecture
-    then
-      lib.warn
-        "${pname} target architecture not specified, choosing ${default_arch}"
-        default_arch
+    then defaultTargetArchitecture
     else targetArchitecture;
 in
 
 gcc10Stdenv.mkDerivation rec {
-  inherit pname;
+  pname = "arangodb";
   version = "3.10.0";
 
   src = fetchFromGitHub {
@@ -71,7 +64,7 @@ gcc10Stdenv.mkDerivation rec {
     "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
 
     # avoid reading /proc/cpuinfo for feature detection
-    "-DTARGET_ARCHITECTURE=${target_arch}"
+    "-DTARGET_ARCHITECTURE=${targetArch}"
   ];
 
   meta = with lib; {
