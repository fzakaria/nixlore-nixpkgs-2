From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] wineWowPackages.staging: attempt to fix
Date: Wed, 18 Nov 2020 18:43:18 +0000
Message-ID: <104198.patch.7cd21a8821d1@nixpkgs.nixlore.dev>
In-Reply-To: <104198@nixpkgs.nixlore.dev>
References: <104198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104198/commits/7cd21a8821d1c21c42e2cbb3836799c1990fefce
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/base.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
index 9b228fba095d..3c3c2a4aff0e 100644
--- a/pkgs/misc/emulators/wine/base.nix
+++ b/pkgs/misc/emulators/wine/base.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, pkgArches, callPackage,
   name, version, src, mingwGccs, monos, geckos, platforms,
   pkgconfig, fontforge, makeWrapper, flex, bison,
-  supportFlags,
+  supportFlags, utillinux, autoconf, perl,
   buildScript ? null, configureFlags ? []
 }:
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
   strictDeps = true;
 
   nativeBuildInputs = [
-    pkgconfig fontforge makeWrapper flex bison
+    autoconf pkgconfig fontforge makeWrapper flex bison utillinux perl
   ]
   ++ lib.optionals supportFlags.mingwSupport mingwGccs;
 
@@ -77,6 +77,12 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
     ./cert-path.patch
   ];
 
+  postPatch = ''
+    if [ -d ./tools ]; then
+      patchShebangs $(find ./tools -executable -type f)
+    fi
+  '';
+
   # Wine locates a lot of libraries dynamically through dlopen().  Add
   # them to the RPATH so that the user doesn't have to set them in
   # LD_LIBRARY_PATH.
