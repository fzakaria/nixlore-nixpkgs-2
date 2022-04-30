From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] Update pkgs/servers/photoprism/libtensorflow.nix
Date: Sat, 30 Apr 2022 00:12:00 +0000
Message-ID: <170953.patch.1fcd78440c10@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953/commits/1fcd78440c10e125be24191f6e81fd4c5b8644c1
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/servers/photoprism/libtensorflow.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/photoprism/libtensorflow.nix b/pkgs/servers/photoprism/libtensorflow.nix
index 82c9da86c2a3..13fc750d4285 100644
--- a/pkgs/servers/photoprism/libtensorflow.nix
+++ b/pkgs/servers/photoprism/libtensorflow.nix
@@ -51,15 +51,13 @@ stdenv.mkDerivation rec {
   '';
 
   # Patch library to use our libc, libstdc++ and others
-  patchPhase =
-    let
-      rpath = lib.makeLibraryPath [ stdenv.cc.libc stdenv.cc.cc.lib ];
-    in
-    ''
-      chmod -R +w lib
-      patchelf --set-rpath "${rpath}:$out/lib" lib/libtensorflow.so
-      patchelf --set-rpath "${rpath}" lib/libtensorflow_framework.so
-    '';
+  patchPhase = let
+    rpath = lib.makeLibraryPath [ stdenv.cc.libc stdenv.cc.cc.lib ];
+  in ''
+    chmod -R +w lib
+    patchelf --set-rpath "${rpath}:$out/lib" lib/libtensorflow.so
+    patchelf --set-rpath "${rpath}" lib/libtensorflow_framework.so
+  '';
 
   buildPhase = ''
     # Write pkg-config file.
