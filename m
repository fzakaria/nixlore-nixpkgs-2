From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caf: 0.18.5 -> 0.18.6
Date: Sat, 28 May 2022 15:35:22 +0000
Message-ID: <175151.patch.8c1d9e4a2c8c@nixpkgs.nixlore.dev>
In-Reply-To: <175151@nixpkgs.nixlore.dev>
References: <175151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175151/commits/8c1d9e4a2c8c1f90d867726b41c1708d82c2be1c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/caf/default.nix | 23 ++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/caf/default.nix b/pkgs/development/libraries/caf/default.nix
index 045595a84fde..041761e3ae71 100644
--- a/pkgs/development/libraries/caf/default.nix
+++ b/pkgs/development/libraries/caf/default.nix
@@ -1,33 +1,44 @@
-{ lib, stdenv, fetchFromGitHub, cmake, openssl }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, openssl
+}:
 
 stdenv.mkDerivation rec {
   pname = "actor-framework";
-  version = "0.18.5";
+  version = "0.18.6";
 
   src = fetchFromGitHub {
     owner = "actor-framework";
     repo = "actor-framework";
     rev = version;
-    sha256 = "04b4kjisb5wzq6pilh8xzbxn7qcjgppl8k65hfv0zi0ja8fyp1xk";
+    hash = "sha256-AW8AXX9t9vYv8tZvFJvrghmz6tZdfbX4hVc2QoBAvhQ=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+  ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+  ];
 
   cmakeFlags = [
     "-DCAF_ENABLE_EXAMPLES:BOOL=OFF"
   ];
 
   doCheck = true;
+
   checkTarget = "test";
+
   preCheck = ''
     export LD_LIBRARY_PATH=$PWD/libcaf_core:$PWD/libcaf_io
     export DYLD_LIBRARY_PATH=$PWD/libcaf_core:$PWD/libcaf_io
   '';
 
   meta = with lib; {
-    description = "An open source implementation of the actor model in C++";
+    description = "Implementation of the actor model";
     homepage = "http://actor-framework.org/";
     license = licenses.bsd3;
     platforms = platforms.unix;
