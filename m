From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix mujs dylib on Darwin
Date: Sat, 09 Sep 2023 14:13:02 +0000
Message-ID: <254247.patch.a1abee075844@nixpkgs.nixlore.dev>
In-Reply-To: <254247@nixpkgs.nixlore.dev>
References: <254247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254247/commits/a1abee0758440a5ba542f1f1466792b6b78a5739
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 057b9874162a..afc0733458d9 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -225,6 +225,9 @@ in stdenv'.mkDerivation (finalAttrs: {
   # See the explanation in addOpenGLRunpath.
   postFixup = lib.optionalString stdenv.isLinux ''
     addOpenGLRunpath $out/bin/mpv
+  '' + lib.optionalString (stdenv.isDarwin && javascriptSupport) ''
+    ${stdenv.cc.targetPrefix}install_name_tool -change "build/release/libmujs.dylib" \
+      "${mujs}/lib/libmujs.dylib" $out/bin/mpv
   '';
 
   passthru = {
