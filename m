From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] dolfin: switch fetchurl -> fetchFromBitbucket
Date: Sun, 07 Feb 2021 04:40:50 +0000
Message-ID: <112262.patch.4a019acc6620@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/4a019acc662041dbd7302586e2a83be39d5ab314
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dolfin/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/dolfin/default.nix b/pkgs/development/libraries/dolfin/default.nix
index 3add389f5c83..a376093d9cfd 100644
--- a/pkgs/development/libraries/dolfin/default.nix
+++ b/pkgs/development/libraries/dolfin/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchFromBitbucket
 , fetchpatch
 # - Python Dependencies
 , python3Packages
@@ -24,9 +24,11 @@ stdenv.mkDerivation rec {
   pname = "dolfin";
   version = "2019.1.0";
 
-  src = fetchurl {
-    url = "https://bitbucket.org/fenics-project/dolfin/downloads/${pname}-${version}.tar.gz";
-    sha256 = "0kbyi4x5f6j4zpasch0swh0ch81w2h92rqm1nfp3ydi4a93vky33";
+  src = fetchFromBitbucket {
+    owner = "fenics-project";
+    repo = "dolfin";
+    rev = version;
+    sha256 = "0zz572yx8sp0g0h9hmk40m5j8mz7bsn0828mi97dval38vyivbax";
   };
 
   patches = [
