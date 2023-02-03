From: "Stefano Marchini" <25510754+smarchini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] folly: propagate dependencies
Date: Fri, 03 Feb 2023 21:04:52 +0000
Message-ID: <214417.patch.5199ef1d17e1@nixpkgs.nixlore.dev>
In-Reply-To: <214417@nixpkgs.nixlore.dev>
References: <214417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214417/commits/5199ef1d17e18ad3891930de211dc463020b3eba
X-GitHub-Login: smarchini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/folly/default.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index 323a9a2f8b46..ff658752cb38 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   ];
 
   # See CMake/folly-deps.cmake in the Folly source tree.
-  buildInputs = [
+  propagatedBuildInputs = [
     boost
     double-conversion
     glog
@@ -53,9 +53,6 @@ stdenv.mkDerivation rec {
     zstd
   ] ++ lib.optional stdenv.isLinux jemalloc;
 
-  # jemalloc headers are required in include/folly/portability/Malloc.h
-  propagatedBuildInputs = lib.optional stdenv.isLinux jemalloc;
-
   NIX_CFLAGS_COMPILE = [ "-DFOLLY_MOBILE=${if follyMobile then "1" else "0"}" "-fpermissive" ];
   cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
 
@@ -65,13 +62,6 @@ stdenv.mkDerivation rec {
       --replace '=''${exec_prefix}//' '=/'
   '';
 
-  # folly-config.cmake, will `find_package` these, thus there should be
-  # a way to ensure abi compatibility.
-  passthru = {
-    inherit boost;
-    fmt = fmt_8;
-  };
-
   meta = with lib; {
     description = "An open-source C++ library developed and used at Facebook";
     homepage = "https://github.com/facebook/folly";
