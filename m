From: "HaxSam" <haxsam@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] ani-cli: resolving comments
Date: Sat, 06 May 2023 09:07:59 +0000
Message-ID: <230301.patch.0bf1e30ac45b@nixpkgs.nixlore.dev>
In-Reply-To: <230301@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301/commits/0bf1e30ac45b4f947b868360ab8033bdca45f9bd
X-GitHub-Login: HaxSam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/ani-cli/default.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index ec6ca056d270..f8e0504f2882 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -14,8 +14,8 @@
 , ffmpeg
 , aria2
 , player ? "mpv"
-, chromecast ? "false"
-, sync ? "false"
+, chromecastSupport ? false
+, sync ? false
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -30,17 +30,22 @@ stdenvNoCC.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ gnugrep gnused curl fzf ffmpeg aria2 ]
-                ++ lib.optional (player == "mpv") mpv
-                ++ lib.optional (player == "vlc") vlc
-                ++ lib.optional (player == "iina") iina
-                ++ lib.optional (chromecast != "false") catt
-                ++ lib.optional (sync != "false") syncplay;
+  runtimeDependencies = [ gnugrep gnused curl fzf ffmpeg aria2 ]
+                          ++ lib.optional (player == "mpv") mpv
+                          ++ lib.optional (player == "vlc") vlc
+                          ++ lib.optional (player == "iina") iina
+                          ++ lib.optional chromecastSupport catt
+                          ++ lib.optional sync syncplay;
 
   installPhase = ''
+    runHook preInstall
+    
     install -Dm755 ani-cli $out/bin/ani-cli
+    
     wrapProgram $out/bin/ani-cli \
       --prefix PATH : ${lib.makeBinPath buildInputs}
+      
+    runHook postInstall
   '';
 
   meta = with lib; {
