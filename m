From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] arangodb: parameterize target architecture
Date: Fri, 11 Aug 2023 18:32:09 +0000
Message-ID: <248568.patch.a5663c059e55@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/a5663c059e554599450ef44c568cfdd098d8dfb2
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If -DTARGET_ARCHITECTURE is supplied arango's cmake configuration will
not use /proc/cpuinfo for feature detection. However, `generic` and
`none` options both fail when building the vendored v8.

This workaround provides some defaults, but warns if no override is
provided.
---
 pkgs/servers/nosql/arangodb/default.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index 7f1c6eb9e4c3..7db4c434cdf0 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -14,10 +14,30 @@
 , snappy
 , lzo
 , which
+, targetArchitecture ? null
 }:
 
-gcc10Stdenv.mkDerivation rec {
+let
   pname = "arangodb";
+
+  default_arch =
+    if gcc10Stdenv.isx86_64
+    then "haswell"
+    else if gcc10Stdenv.isAarch64
+    then "zen"
+    else "none";
+
+  target_arch =
+    if isNull targetArchitecture
+    then
+      lib.warn
+        "${pname} target architecture not specified, choosing ${default_arch}"
+        default_arch
+    else targetArchitecture;
+in
+
+gcc10Stdenv.mkDerivation rec {
+  inherit pname;
   version = "3.10.0";
 
   src = fetchFromGitHub {
@@ -51,7 +71,7 @@ gcc10Stdenv.mkDerivation rec {
     "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
 
     # avoid reading /proc/cpuinfo for feature detection
-    "-DTARGET_ARCHITECTURE=generic"
+    "-DTARGET_ARCHITECTURE=${target_arch}"
   ];
 
   meta = with lib; {
