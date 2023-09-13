From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] furnace: Make GL renderer optional, drop GCC 12 workaround flags
Date: Wed, 13 Sep 2023 16:06:48 +0000
Message-ID: <254979.patch.f35ea03c3ace@nixpkgs.nixlore.dev>
In-Reply-To: <254979@nixpkgs.nixlore.dev>
References: <254979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254979/commits/f35ea03c3ace1c4605ef1cd13dc8c629380d9a1a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/furnace/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
index 0315dbad981c..bfb09c6de8ec 100644
--- a/pkgs/applications/audio/furnace/default.nix
+++ b/pkgs/applications/audio/furnace/default.nix
@@ -20,8 +20,10 @@
 , Cocoa
 , portaudio
 , alsa-lib
-# Use GLES instead of GL
-, withGLES ? stdenv.hostPlatform.isAarch
+# Enable GL/GLES rendering
+, withGL ? !stdenv.hostPlatform.isDarwin
+# Use GLES instead of GL, some platforms have better support for one than the other
+, preferGLES ? stdenv.hostPlatform.isAarch
 }:
 
 stdenv.mkDerivation rec {
@@ -79,17 +81,12 @@ stdenv.mkDerivation rec {
     "-DWITH_JACK=${if withJACK then "ON" else "OFF"}"
     "-DWITH_PORTAUDIO=ON"
     "-DWITH_RENDER_SDL=ON"
-    "-DWITH_RENDER_OPENGL=ON"
-    "-DUSE_GLES=${lib.boolToString withGLES}"
+    "-DWITH_RENDER_OPENGL=${lib.boolToString withGL}"
     "-DWARNINGS_ARE_ERRORS=ON"
+  ] ++ lib.optionals withGL [
+    "-DUSE_GLES=${lib.boolToString preferGLES}"
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString (lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12") [
-    # Needed with GCC 12 but breaks on darwin (with clang) or aarch64 (old gcc)
-    "-Wno-error=mismatched-new-delete"
-    "-Wno-error=use-after-free"
-  ]);
-
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Normal CMake install phase on Darwin only installs the binary, the user is expected to use CPack to build a
     # bundle. That adds alot of overhead for not much benefit (CPack is currently abit broken, and needs impure access
