From: "logo4poop" <logo4poop@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hashlink: add x86_64-darwin compatibility
Date: Thu, 29 Sep 2022 20:58:19 +0000
Message-ID: <193580.patch.b58839641dea@nixpkgs.nixlore.dev>
In-Reply-To: <193580@nixpkgs.nixlore.dev>
References: <193580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193580/commits/b58839641deac1e4c8bad7d2f628d393f8b5e768
X-GitHub-Login: l0go
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/hashlink/default.nix         | 13 ++++--
 .../interpreters/hashlink/hashlink.patch      | 40 +++++++++++++++----
 2 files changed, 42 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
index eb69bd4103d2..f70072b9db82 100644
--- a/pkgs/development/interpreters/hashlink/default.nix
+++ b/pkgs/development/interpreters/hashlink/default.nix
@@ -12,12 +12,13 @@
 , pcre
 , SDL2
 , sqlite
+, getconf
 }:
 
 stdenv.mkDerivation rec {
   pname = "hashlink";
   version = "1.12";
-
+  
   src = fetchFromGitHub {
     owner = "HaxeFoundation";
     repo = "hashlink";
@@ -43,11 +44,17 @@ stdenv.mkDerivation rec {
     sqlite
   ];
 
+  nativeBuildInputs = [ getconf ];
+
+  postFixup = lib.optionalString stdenv.isDarwin ''
+    install_name_tool -change libhl.dylib $out/lib/libhl.dylib $out/bin/hl
+  '';
+  
   meta = with lib; {
     description = "A virtual machine for Haxe";
     homepage = "https://hashlink.haxe.org/";
     license = licenses.mit;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ iblech locallycompact ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    maintainers = with maintainers; [ iblech locallycompact logo ];
   };
 }
diff --git a/pkgs/development/interpreters/hashlink/hashlink.patch b/pkgs/development/interpreters/hashlink/hashlink.patch
index 5e699073d02d..20d4eedd5a8a 100644
--- a/pkgs/development/interpreters/hashlink/hashlink.patch
+++ b/pkgs/development/interpreters/hashlink/hashlink.patch
@@ -1,8 +1,32 @@
-*** a/Makefile  1970-01-01 01:00:01.000000000 +0100
---- b/Makefile  2022-06-21 23:36:10.023460654 +0200
-*************** endif
-*** 109,110 ****
---- 109,111 ----
-  LIBOPENAL = -lopenal
-+ LIBOPENGL = -lGL
-  RELEASE_NAME = linux
+--- a/Makefile
++++ b/Makefile
+@@ -107,6 +107,7 @@ LIBFLAGS += -L/opt/libjpeg-turbo/lib64
+ endif
+ 
+ LIBOPENAL = -lopenal
++LIBOPENGL = -lGL
+ RELEASE_NAME = linux
+ 
+ endif
+--- a/libs/sdl/gl.c
++++ b/libs/sdl/gl.c
+@@ -7,7 +7,7 @@
+ #	include <OpenGLES/ES3/gl.h>
+ #	define HL_GLES
+ #elif defined(HL_MAC)
+-#	include <SDL.h>
++#	include <SDL2/SDL.h>
+ #	include <OpenGL/gl3.h>
+ #	define glBindImageTexture(...) hl_error("Not supported on OSX")
+ #	define glDispatchCompute(...) hl_error("Not supported on OSX")
+--- a/libs/sdl/sdl.c
++++ b/libs/sdl/sdl.c
+@@ -7,7 +7,7 @@
+ #	include <SDL.h>
+ #	include <SDL_syswm.h>
+ #elif defined(HL_MAC)
+-#	include <SDL.h>
++#	include <SDL2/SDL.h>
+ #else
+ #	include <SDL2/SDL.h>
+ #endif
