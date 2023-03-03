From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mpvScripts.occivink: Minor fixes to the generic helper
Date: Fri, 03 Mar 2023 12:35:23 +0000
Message-ID: <219349.patch.290dcc75e9a9@nixpkgs.nixlore.dev>
In-Reply-To: <219349@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349/commits/290dcc75e9a9a081041abd4ef40f41a6d10cb9f2
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Renamed 'name' parameter to avoid collisions with mkDerivation's one.
- Ensured the passed parameters can always override generic defaults.
---
 pkgs/applications/video/mpv/scripts/occivink.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
index fc37dd1fe1f2..79c61ad978ec 100644
--- a/pkgs/applications/video/mpv/scripts/occivink.nix
+++ b/pkgs/applications/video/mpv/scripts/occivink.nix
@@ -4,10 +4,10 @@
 }:
 
 let
-  script = { name, ... }@p:
-    stdenvNoCC.mkDerivation (lib.attrsets.recursiveUpdate p {
-      pname = "mpv_${name}";
-      passthru.scriptName = "${name}.lua";
+  script = { n, ... }@p:
+    stdenvNoCC.mkDerivation (lib.attrsets.recursiveUpdate {
+      pname = "mpv_${n}";
+      passthru.scriptName = "${n}.lua";
 
       src = fetchFromGitHub {
         owner = "occivink";
@@ -20,7 +20,7 @@ let
       dontBuild = true;
       installPhase = ''
         mkdir -p $out/share/mpv/scripts
-        cp -r scripts/${name}.lua $out/share/mpv/scripts/
+        cp -r scripts/${n}.lua $out/share/mpv/scripts/
       '';
 
       meta = with lib; {
@@ -29,16 +29,16 @@ let
         platforms = platforms.all;
         maintainers = with maintainers; [ nicoo ];
       };
-    });
+    } p);
 
 in
 {
 
   # Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
-  seekTo = script { name = "seek-to"; meta.description = "Mpv script for seeking to a specific position"; };
+  seekTo = script { n = "seek-to"; meta.description = "Mpv script for seeking to a specific position"; };
 
   blacklistExtensions = script {
-    name = "blacklist-extensions";
+    n = "blacklist-extensions";
     meta.description = "Automatically remove playlist entries based on their extension.";
   };
 
