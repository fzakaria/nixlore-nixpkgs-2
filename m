From: "Joshua Fern" <JoshuaFern@ProtonMail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dosbox-staging: writeShellScript into makeWrapper
Date: Sat, 09 Oct 2021 00:09:48 +0000
Message-ID: <141044.patch.f9b4e32ca88b@nixpkgs.nixlore.dev>
In-Reply-To: <141044@nixpkgs.nixlore.dev>
References: <141044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141044/commits/f9b4e32ca88b72a0f0fdd5fd7a491b7853ad845f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/dosbox-staging/default.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
index 5ee1657acdec..3322c43a0c54 100644
--- a/pkgs/misc/emulators/dosbox-staging/default.nix
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -1,14 +1,9 @@
-{ stdenv, lib, fetchFromGitHub, writeShellScript
-, gtest, meson, ninja, pkg-config
+{ lib, fetchFromGitHub, stdenv
+, gtest, makeWrapper, meson, ninja, pkg-config
 , alsa-lib, fluidsynth, libGL, libGLU, libogg, libpng, munt, opusfile, SDL2, SDL2_net
 }:
 
-let
-  dosbox_run = writeShellScript "dosbox" ''
-    $(dirname "$0")/dosbox-staging "$@"
-  '';
-
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "dosbox-staging";
   version = "0.77.1";
 
@@ -19,7 +14,7 @@ in stdenv.mkDerivation rec {
     sha256 = "07jwmmm1bhfxavlhl854cj8l5iy5hqx5hpwkkjbcwqg7yh9jfs2x";
   };
 
-  nativeBuildInputs = [ gtest meson ninja pkg-config ];
+  nativeBuildInputs = [ gtest makeWrapper meson ninja pkg-config ];
   buildInputs = [ alsa-lib fluidsynth libGL libGLU libogg libpng munt opusfile SDL2 SDL2_net ];
 
   hardeningDisable = [ "format" ];
@@ -39,7 +34,7 @@ in stdenv.mkDerivation rec {
     # binary to be named dosbox, but get out of the way of vanilla dosbox if the user
     # desires to install that as well.
     mv $out/bin/dosbox $out/bin/${pname}
-    cp -r ${dosbox_run} "$out/bin/dosbox"
+    makeWrapper $out/bin/dosbox-staging $out/bin/dosbox
     cp $out/share/man/man1/dosbox.1.gz $out/share/man/man1/${pname}.1.gz
   '';
 
