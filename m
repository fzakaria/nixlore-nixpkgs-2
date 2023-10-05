From: "Jacob Birkett" <spikespaz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prismlauncher: move shellWrapper to let block
Date: Thu, 05 Oct 2023 05:36:48 +0000
Message-ID: <259122.patch.8be05482df41@nixpkgs.nixlore.dev>
In-Reply-To: <259122@nixpkgs.nixlore.dev>
References: <259122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259122/commits/8be05482df410454a2e59d456ddc643f4a3bd261
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/prismlauncher/wrapper.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
index 26edf7972a94..b2fd4f656f87 100644
--- a/pkgs/games/prismlauncher/wrapper.nix
+++ b/pkgs/games/prismlauncher/wrapper.nix
@@ -34,13 +34,6 @@
 # `LD_LIBRARY_PATH` so that the launcher can use the correct one
 # depending on the desktop environment used.
 , withWaylandGLFW ? false
-# By default, this package uses a binary wrapper for `wrapQtAppsHook`.
-# Enabling `shellWrapper` will add `makeWrapper` to `nativeBuildInputs`,
-# causing `wrapQtAppsHook` to output a shell wrapper instead.
-# This is needed for checking environment variables at runtime
-# and modifying others if necessary (see above option for example).
-# Warning: This can make the program start slower, by about four milliseconds.
-, shellWrapper ? withWaylandGLFW
 
 , jdks ? [ jdk17 jdk8 ]
 , additionalLibs ? [ ]
@@ -48,13 +41,21 @@
 }:
 
 assert lib.assertMsg (withWaylandGLFW -> stdenv.isLinux) "withWaylandGLFW is only available on Linux";
-assert lib.assertMsg (withWaylandGLFW -> shellWrapper) "withWaylandGLFW requires shellWrapper";
 
 let
+  # By default, this package uses a binary wrapper for `wrapQtAppsHook`.
+  # Enabling `shellWrapper` will add `makeWrapper` to `nativeBuildInputs`,
+  # causing `wrapQtAppsHook` to output a shell wrapper instead.
+  # This is needed for checking environment variables at runtime
+  # and modifying others if necessary (see above option for example).
+  # Warning: This can make the program start slower, by about four milliseconds.
+  shellWrapper = withWaylandGLFW;
+
   prismlauncherFinal = prismlauncher-unwrapped.override {
     inherit msaClientID gamemodeSupport;
   };
 in
+
 symlinkJoin {
   name = "prismlauncher-${prismlauncherFinal.version}";
 
