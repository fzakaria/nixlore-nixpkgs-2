From: "Tom Manner" <tsmanner@us.ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rapidcheck: refactor postInstall
Date: Tue, 08 Dec 2020 19:14:21 +0000
Message-ID: <106376.patch.9c222abd5fc1@nixpkgs.nixlore.dev>
In-Reply-To: <106376@nixpkgs.nixlore.dev>
References: <106376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106376/commits/9c222abd5fc16bf42b01e78c9415256539d2363d
X-GitHub-Login: tsmanner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RapidCheck's extras were not accessible through the package, with the exception of boost_test, which was being copied directly into the core include directory.  RapidTest's documentation for that module says to add the `extras/boost_test/include` directory to your include path, but the nixpkgs derivation for it puts the file in `$out/include/rapidtest`.

> This support is available through the `extras/boost_test` module. You can either directly add the `extras/boost_test/include` directory to your include path or link against the `rapidcheck_boost_test` target in your `CMakeLists.txt`. You can then simply `#include <rapidcheck/boost_test.h>`. Note that `rapidcheck/boost_test.h` needs to be included after any Boost Test headers.

This commit repaces the copy of that one header with an `rsync` of all files, except `CMakeLists.txt`s, from `$src/extras` into `$out/extras` so that the output path matches what the rapidtest documentation expects.  Accessing all extras is now possible by adding `"${pkgs.rapidtest}/extras/<extra>/include"` to your list of include paths.
---
 pkgs/development/libraries/rapidcheck/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/rapidcheck/default.nix b/pkgs/development/libraries/rapidcheck/default.nix
index bf96e8e76b87..9eb3e6c7a946 100644
--- a/pkgs/development/libraries/rapidcheck/default.nix
+++ b/pkgs/development/libraries/rapidcheck/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, cmake, fetchFromGitHub }:
+{ stdenv, cmake, fetchFromGitHub, rsync }:
 
 stdenv.mkDerivation rec {
   pname = "rapidcheck";
@@ -11,10 +11,12 @@ stdenv.mkDerivation rec {
     sha256 = "0n8l0mlq9xqmpkgcj5xicicd1my2cfwxg25zdy8347dqkl1ppgbs";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ cmake rsync ];
 
+  # Install the extras headers
   postInstall = ''
-    cp ../extras/boost_test/include/rapidcheck/boost_test.h $out/include/rapidcheck
+    cd $src
+    rsync --filter="- **CMakeLists.txt" -acRv extras $out
   '';
 
   meta = with stdenv.lib; {
