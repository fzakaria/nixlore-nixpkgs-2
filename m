From: "GRBurst" <GRBurst@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] format and remove comments
Date: Thu, 23 Sep 2021 16:38:43 +0000
Message-ID: <139193.patch.b40050ca4f3c@nixpkgs.nixlore.dev>
In-Reply-To: <139193@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193/commits/b40050ca4f3cc68b0a8204c3dd612ba5a039b2c2
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GRBurst <GRBurst@protonmail.com>
---
 pkgs/games/runescape3/default.nix | 26 +-------------------------
 1 file changed, 1 insertion(+), 25 deletions(-)

diff --git a/pkgs/games/runescape3/default.nix b/pkgs/games/runescape3/default.nix
index 89bd538c3d1e..4d1863f77be3 100644
--- a/pkgs/games/runescape3/default.nix
+++ b/pkgs/games/runescape3/default.nix
@@ -7,8 +7,6 @@
 }:
 let
 
-  # Please keep the version x.y.0.z and do not update to x.y.76.z because the
-  # source of the latter disappears much faster.
   version = "2.2.9";
   pname = "runescape-launcher";
 
@@ -23,14 +21,12 @@ let
 
     inherit src;
 
-    # Required for compilation
     nativeBuildInputs = [
-      autoPatchelfHook # Automatically setup the loader, and do the magic (see at bottom)
+      autoPatchelfHook
       wrapGAppsHook
       dpkg
     ];
 
-    # Required at running time
     buildInputs = [
       glibc
       gcc-unwrapped
@@ -70,8 +66,6 @@ let
       unset XMODIFIERS
     '';
 
-    # setcap cap_setfcap+ep /usr/share/games/runescape-launcher/runescape 
-    # Extract and copy executable in $out/bin
     installPhase = ''
       mkdir -p $out/bin $out/share
       dpkg -x $src $out
@@ -117,21 +111,3 @@ in
    multiPkgs = pkgs: [ libGL ];
    runScript = "runescape-launcher";
 }
-
-# rs2client manual patching (what autoPatchelfHook gives you)
-
-# missing libs:
-# > ldd rs2client | grep 'not found' | cut -d '=' -f1
-# => libSDL2-2.0.so.0 libGL.so.1 libcrypto.so.1.1 libssl.so.1.1 libz.so.1 
-
-# get missing libs:
-# > for dep in libSDL2-2.0.so.0 libGL.so.1 libcrypto.so.1.1 libssl.so.1.1 libz.so.1 ; do echo "~ $dep ~"; nix-locate -1 -w lib/${dep}; echo " "; done
-# => SDL2 xorg_sys_opengl libglvnd openssl zlib
-
-# library paths
-# > run nix repl '<nixpkgs>'
-# >> with pkgs; lib.makeLibraryPath [ SDL2 xorg_sys_opengl libglvnd openssl zlib ]
-
-# patch
-# > nix-shell -p binutils stdenv wget dpkg nix-index stdenv.cc
-# >> patchelf  --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "/nix/store/h4bjldjkw2mkmw478vbl3c4d8bg6zhfr-SDL2-2.0.12/lib:/nix/store/18wjma10bj945s84ign49386pixlsrhm-xorg-sys-opengl-3/lib:/nix/store/bnydnhhi4vib1f17han6bdjm8f08hjz2-libglvnd-1.2.0/lib:/nix/store/s54w52i1my3039krfvhyizwpbxcmiadi-openssl-1.1.1f/lib:/nix/store/hk87010wz87bqvg5az5vzpsxhq9bl9ky-zlib-1.2.11/lib" ~/Jagex/launcher/rs2client
