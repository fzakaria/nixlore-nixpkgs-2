From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] Revert "Fix mujs dylib on Darwin"
Date: Thu, 14 Sep 2023 00:04:00 +0000
Message-ID: <255038.patch.3a48ddc42eb6@nixpkgs.nixlore.dev>
In-Reply-To: <255038@nixpkgs.nixlore.dev>
References: <255038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255038/commits/3a48ddc42eb6e553dc85aa17861bd67e4d5b87bd
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mujs already fixes its dylib.

This reverts commit a1abee0758440a5ba542f1f1466792b6b78a5739.
---
 pkgs/applications/video/mpv/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index afc0733458d9..057b9874162a 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -225,9 +225,6 @@ in stdenv'.mkDerivation (finalAttrs: {
   # See the explanation in addOpenGLRunpath.
   postFixup = lib.optionalString stdenv.isLinux ''
     addOpenGLRunpath $out/bin/mpv
-  '' + lib.optionalString (stdenv.isDarwin && javascriptSupport) ''
-    ${stdenv.cc.targetPrefix}install_name_tool -change "build/release/libmujs.dylib" \
-      "${mujs}/lib/libmujs.dylib" $out/bin/mpv
   '';
 
   passthru = {
