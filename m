From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscripten: generate libembind*.a
Date: Tue, 03 Aug 2021 18:24:59 +0000
Message-ID: <132570.patch.800ba0d58b65@nixpkgs.nixlore.dev>
In-Reply-To: <132570@nixpkgs.nixlore.dev>
References: <132570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132570/commits/800ba0d58b65f1ba0fd412f6d0ba2febe9be3eb0
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously building applications/libraries with "--bind" would not be
covered by the cache.
---
 pkgs/development/compilers/emscripten/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 47ae2f76b750..84520ca52e08 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -92,9 +92,11 @@ stdenv.mkDerivation rec {
       # wasm2c doesn't work with PIC
       $out/bin/emcc -s WASM2C -s STANDALONE_WASM $LTO test.c
 
-      for MT in "" "-s USE_PTHREADS"; do
-        for RELOCATABLE in "" "-s RELOCATABLE"; do
-          $out/bin/emcc $RELOCATABLE $MT $LTO test.c
+      for BIND in "" "--bind"; do
+        for MT in "" "-s USE_PTHREADS"; do
+          for RELOCATABLE in "" "-s RELOCATABLE"; do
+            $out/bin/emcc $RELOCATABLE $BIND $MT $LTO test.c
+          done
         done
       done
     done
