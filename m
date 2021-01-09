From: "storvik" <petterstorvik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clpm: symlink libraries
Date: Sat, 09 Jan 2021 12:03:00 +0000
Message-ID: <108849.patch.319e39c61a66@nixpkgs.nixlore.dev>
In-Reply-To: <108849@nixpkgs.nixlore.dev>
References: <108849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108849/commits/319e39c61a667ad5489a5f401acb9ac88b680980
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid copying libraries to build dir, use symlink instead.
---
 pkgs/development/tools/clpm/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
index 1fe07be3731a..e051dfef19b3 100644
--- a/pkgs/development/tools/clpm/default.nix
+++ b/pkgs/development/tools/clpm/default.nix
@@ -10,10 +10,10 @@ stdenv.mkDerivation rec {
   version = "0.3.5";
 
   src = fetchgit {
-    rev = "v${version}";
     url = "https://gitlab.common-lisp.net/clpm/clpm";
-    sha256 = "0jivnnp3z148yf4c2nzzr5whz76w5kjhsb97z2vs5maiwf79y2if";
+    rev = "v${version}";
     fetchSubmodules = true;
+    sha256 = "0jivnnp3z148yf4c2nzzr5whz76w5kjhsb97z2vs5maiwf79y2if";
   };
 
   buildInputs = [
@@ -21,13 +21,9 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
-  libssl = openssl.out;
-
   buildPhase = ''
-    # Libs are copied working directory to avoid error when build script tries to deploy them
-    cp $libssl/lib/libcrypto.so.* .
-    cp $libssl/lib/libssl.so.* .
-
+    ln -s ${openssl.out}/lib/libcrypto.so.* .
+    ln -s ${openssl.out}/lib/libssl.so.* .
     common-lisp.sh --script scripts/build.lisp
   '';
 
