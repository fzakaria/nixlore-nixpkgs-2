From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsurvive: depend on generic blas and lapack
Date: Sat, 13 Nov 2021 11:00:18 +0000
Message-ID: <145736.patch.b8f372eda3e5@nixpkgs.nixlore.dev>
In-Reply-To: <145736@nixpkgs.nixlore.dev>
References: <145736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145736/commits/b8f372eda3e5fbcf7b66ce233fd5b8fe37ab5121
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not necessary to use liblapack or openblas specifically.
---
 pkgs/development/libraries/libsurvive/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libsurvive/default.nix b/pkgs/development/libraries/libsurvive/default.nix
index 08be9c1a35d2..4d7291c9b349 100644
--- a/pkgs/development/libraries/libsurvive/default.nix
+++ b/pkgs/development/libraries/libsurvive/default.nix
@@ -3,9 +3,9 @@
 , cmake
 , pkg-config
 , freeglut
-, liblapack
+, lapack
 , libusb1
-, openblas
+, blas
 , zlib
 }:
 
@@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     freeglut
-    liblapack
+    lapack
     libusb1
-    openblas
+    blas
     zlib
   ];
 
