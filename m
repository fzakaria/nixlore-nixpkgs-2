From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] enigma: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:24:26 +0000
Message-ID: <602049.patch.4937d2751e72@nixpkgs.nixlore.dev>
In-Reply-To: <602049@nixpkgs.nixlore.dev>
References: <602049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602049/commits/4937d2751e7215ca91bc7e25c2e48d537b164930
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enigma/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/enigma/package.nix b/pkgs/by-name/en/enigma/package.nix
index 77f2f45c9b5c..70c1cac32430 100644
--- a/pkgs/by-name/en/enigma/package.nix
+++ b/pkgs/by-name/en/enigma/package.nix
@@ -8,7 +8,9 @@
   gettext,
   imagemagick,
   curl,
+  libintl,
   libpng,
+  libx11,
   SDL2,
   SDL2_image,
   SDL2_mixer,
@@ -34,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     gettext
@@ -49,6 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     xercesc
     curl
     xdg-utils
+    libintl # Otherwise configure builds the bundled intl where libc has no gettext
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libx11 # X11/Xlib.h for SDL_syswm.h of sdl2-compat
   ];
 
   # The configure script of enigma uses pkg-config to determine the header
@@ -58,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   # We don't use configureFlags here so that the shell can correctly carry
   # out the interpolation.
   preConfigure = ''
-    export SDL_CFLAGS=$(sdl2-config --cflags)
+    export SDL_CFLAGS=$(${lib.getExe' (lib.getDev SDL2) "sdl2-config"} --cflags)
   '';
 
   postInstall = ''
