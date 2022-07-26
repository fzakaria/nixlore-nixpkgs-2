From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use `make -C` instead of pushd/make/popd
Date: Tue, 26 Jul 2022 13:51:00 +0000
Message-ID: <182974.patch.9e0782b4baec@nixpkgs.nixlore.dev>
In-Reply-To: <182974@nixpkgs.nixlore.dev>
References: <182974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182974/commits/9e0782b4baec181e6a51ff6c78f7680beca63264
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make order of make invocations consistent across `buildPhase` and
`installPhase`
---
 pkgs/tools/games/ps3iso-utils/default.nix | 24 ++++++-----------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/games/ps3iso-utils/default.nix b/pkgs/tools/games/ps3iso-utils/default.nix
index 28ec4ac9bdd0..c7f4dde57b31 100644
--- a/pkgs/tools/games/ps3iso-utils/default.nix
+++ b/pkgs/tools/games/ps3iso-utils/default.nix
@@ -16,30 +16,18 @@ stdenv.mkDerivation rec {
   };
 
   buildPhase = ''
-    pushd makeps3iso
-    make
-    ls
-    popd
-
-    pushd extractps3iso
-    make
-    popd
-
-    pushd patchps3iso
-    make
-    popd
-
-    pushd splitps3iso
-    make
-    popd
+    make -C extractps3iso
+    make -C makeps3iso
+    make -C patchps3iso
+    make -C splitps3iso
   '';
 
   installPhase = ''
     mkdir -p $out/bin
-    install -m 0755 makeps3iso/makeps3iso $out/bin
-    install -m 0755 splitps3iso/splitps3iso $out/bin
     install -m 0755 extractps3iso/extractps3iso $out/bin
+    install -m 0755 makeps3iso/makeps3iso $out/bin
     install -m 0755 patchps3iso/patchps3iso $out/bin
+    install -m 0755 splitps3iso/splitps3iso $out/bin
   '';
 
 
