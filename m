From: "logo4poop" <logo4poop@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashlink: 1.12 -> 1.13
Date: Tue, 31 Jan 2023 05:31:15 +0000
Message-ID: <213722.patch.dae19d87dbb6@nixpkgs.nixlore.dev>
In-Reply-To: <213722@nixpkgs.nixlore.dev>
References: <213722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213722/commits/dae19d87dbb654bf2740a3822740844e3b3bd8de
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94edb149a581a6bc67b89c9d70cb02c8e3935894)
---
 .../interpreters/hashlink/default.nix         |  6 ++--
 .../interpreters/hashlink/hashlink.patch      | 32 -------------------
 2 files changed, 2 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/development/interpreters/hashlink/hashlink.patch

diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
index 1af48cba55ab..d354343a53a5 100644
--- a/pkgs/development/interpreters/hashlink/default.nix
+++ b/pkgs/development/interpreters/hashlink/default.nix
@@ -17,17 +17,15 @@
 
 stdenv.mkDerivation rec {
   pname = "hashlink";
-  version = "1.12";
+  version = "1.13";
 
   src = fetchFromGitHub {
     owner = "HaxeFoundation";
     repo = "hashlink";
     rev = version;
-    sha256 = "AiUGhTxz4Pkrks4oE+SAuAQPMuC5T2B6jo3Jd3sNrkQ=";
+    sha256 = "lpHW0JWxbLtOBns3By56ZBn47CZsDzwOFBuW9MlERrE=";
   };
 
-  patches = [ ./hashlink.patch ];
-
   makeFlags = [ "PREFIX=$(out)" ];
 
   buildInputs = [
diff --git a/pkgs/development/interpreters/hashlink/hashlink.patch b/pkgs/development/interpreters/hashlink/hashlink.patch
deleted file mode 100644
index 20d4eedd5a8a..000000000000
--- a/pkgs/development/interpreters/hashlink/hashlink.patch
+++ /dev/null
@@ -1,32 +0,0 @@
---- a/Makefile
-+++ b/Makefile
-@@ -107,6 +107,7 @@ LIBFLAGS += -L/opt/libjpeg-turbo/lib64
- endif
- 
- LIBOPENAL = -lopenal
-+LIBOPENGL = -lGL
- RELEASE_NAME = linux
- 
- endif
---- a/libs/sdl/gl.c
-+++ b/libs/sdl/gl.c
-@@ -7,7 +7,7 @@
- #	include <OpenGLES/ES3/gl.h>
- #	define HL_GLES
- #elif defined(HL_MAC)
--#	include <SDL.h>
-+#	include <SDL2/SDL.h>
- #	include <OpenGL/gl3.h>
- #	define glBindImageTexture(...) hl_error("Not supported on OSX")
- #	define glDispatchCompute(...) hl_error("Not supported on OSX")
---- a/libs/sdl/sdl.c
-+++ b/libs/sdl/sdl.c
-@@ -7,7 +7,7 @@
- #	include <SDL.h>
- #	include <SDL_syswm.h>
- #elif defined(HL_MAC)
--#	include <SDL.h>
-+#	include <SDL2/SDL.h>
- #else
- #	include <SDL2/SDL.h>
- #endif
