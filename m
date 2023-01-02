From: "COLAMAroro" <github@rondier.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply other suggestions from code review
Date: Mon, 02 Jan 2023 18:19:22 +0000
Message-ID: <208787.patch.dcaed354bd52@nixpkgs.nixlore.dev>
In-Reply-To: <208787@nixpkgs.nixlore.dev>
References: <208787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208787/commits/dcaed354bd52104677eb30460088e627ce74e465
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable extra options through attributs
  - Use `buildWithUpx` for the `-compress` flag
  - Use `buildWithX11` for the `X11` support
  - Use `buildWithWeb` for the web support
  - It doesn't influence the compiler itself, only programs built with V
- Use `buildInputs` for BoehmGC (instead of manually settings `CFLAGS`
- Less verbose comment for shebang patching
---
 pkgs/development/compilers/vlang/default.nix | 43 ++++++++++++--------
 1 file changed, 26 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
index 8de42f0cf7e7..31f4eefb1c24 100644
--- a/pkgs/development/compilers/vlang/default.nix
+++ b/pkgs/development/compilers/vlang/default.nix
@@ -3,6 +3,11 @@
 , fetchFromGitHub
 , makeWrapper
 , boehmgc
+, upx
+, xorg
+, libGL
+, freetype
+, openssl
 }:
 
 let
@@ -12,6 +17,10 @@ let
   });
 in
 stdenv.mkDerivation rec {
+  buildWithUpx = false; # Enable "-compress" flag.
+  buildWithX11 = false; # Enable X11 support.
+  buildWithWeb = false; # Enable web support.
+
   pname = "vlang";
   version = "weekly.2023.01";
 
@@ -40,6 +49,21 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = [ staticBoehmgc ];
+
+  propagatedBuildInputs = [
+  ] ++ lib.optional buildWithUpx [
+    upx
+  ] ++ lib.optional buildWithX11 [
+    xorg.libX11.dev
+    xorg.libXi.dev
+    xorg.libXcursor.dev
+    libGL.dev
+    freetype
+  ] ++ lib.optional buildWithWeb [
+    openssl
+  ];
+
   makeFlags = [
     "local=1"
     "VC=${vc}"
@@ -47,11 +71,9 @@ stdenv.mkDerivation rec {
 
   preBuild = ''
     export HOME=$(mktemp -d)
+
     # We need to set the target system, because the auto-detection doesn't work that great.
     export VFLAGS="-os ${targetSystem} -showcc -skip-unused"
-    # We also need gc.h in the include path.
-    export CFLAGS="-I${staticBoehmgc.dev}/include"
-    export LDFLAGS="-L${staticBoehmgc}/lib"
 
     # patch the code to use our static compiled BoehmGC
     sed -i "s|@VEXEROOT/thirdparty/tcc/lib/libgc.a|${staticBoehmgc}/lib/libgc.a|" vlib/builtin/builtin_d_gcboehm.c.v
@@ -93,24 +115,11 @@ stdenv.mkDerivation rec {
   '';
 
   preFixup = ''
-    # We need to patch the shebang of file "lib/cmd/tools/git_pre_commit_hook.vsh"
-    # and file "lib/vlib/v/tests/script_with_no_extension"
-    # Going from "#!/usr/bin/env -S v -raw-vsh-tmp-prefix tmp"
-    # To "#!$out/v -raw-vsh-tmp-prefix tmp"
+    # We need to patch the shebangs to point to our v
     sed -i "1s|.*|#!$out/bin/v -raw-vsh-tmp-prefix tmp|" $out/lib/cmd/tools/git_pre_commit_hook.vsh
     sed -i "1s|.*|#!$out/bin/v -raw-vsh-tmp-prefix tmp|" $out/lib/vlib/v/tests/script_with_no_extension
   '';
 
-  /* Details concerning features:
-    If you want to use `-compress`, you need to add `upx` in your build inputs.
-    If you want to build x11 apps (like examples/2048.v) you will need:
-    - `xorg.libX11.dev`
-    - `xorg.libXi.dev`
-    - `xorg.libXcursor.dev`
-    - `libGL.dev`
-    - `freetype`
-    If you want to build web apps (using `net.http` or `net.websocket`) you will need `openssl`.
-  */
   meta = with lib; {
     homepage = "https://vlang.io/";
     description = "Simple, fast, safe, compiled language for developing maintainable software";
