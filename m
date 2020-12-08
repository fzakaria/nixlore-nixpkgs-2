From: "Tom Manner" <tsmanner@us.ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rapidcheck: remove rsync dependency
Date: Tue, 08 Dec 2020 19:14:22 +0000
Message-ID: <106376.patch.1c2a4b97161b@nixpkgs.nixlore.dev>
In-Reply-To: <106376@nixpkgs.nixlore.dev>
References: <106376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106376/commits/1c2a4b97161b2f2afd73b82937609366a9fb432a
X-GitHub-Login: tsmanner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the dependency on rsync in favor of cp/chmod/rm to do the filtering.
---
 pkgs/development/libraries/rapidcheck/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/rapidcheck/default.nix b/pkgs/development/libraries/rapidcheck/default.nix
index 9eb3e6c7a946..492e12289781 100644
--- a/pkgs/development/libraries/rapidcheck/default.nix
+++ b/pkgs/development/libraries/rapidcheck/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, cmake, fetchFromGitHub, rsync }:
+{ stdenv, cmake, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "rapidcheck";
@@ -11,12 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "0n8l0mlq9xqmpkgcj5xicicd1my2cfwxg25zdy8347dqkl1ppgbs";
   };
 
-  nativeBuildInputs = [ cmake rsync ];
+  nativeBuildInputs = [ cmake ];
 
   # Install the extras headers
   postInstall = ''
-    cd $src
-    rsync --filter="- **CMakeLists.txt" -acRv extras $out
+    cp -r $src/extras $out
+    chmod -R +w $out/extras
+    rm $out/extras/CMakeLists.txt
+    rm $out/extras/**/CMakeLists.txt
   '';
 
   meta = with stdenv.lib; {
