From: "lunik1" <13547699+lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/video/mpv/scripts/youtube-quality.nix
Date: Tue, 01 Jun 2021 20:54:13 +0000
Message-ID: <125284.patch.5fec9ad6315c@nixpkgs.nixlore.dev>
In-Reply-To: <125284@nixpkgs.nixlore.dev>
References: <125284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125284/commits/5fec9ad6315ce1d862b4f1fbfba003990c2da26c
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../applications/video/mpv/scripts/youtube-quality.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/youtube-quality.nix b/pkgs/applications/video/mpv/scripts/youtube-quality.nix
index 2722c642bd24..3c55a36d0a79 100644
--- a/pkgs/applications/video/mpv/scripts/youtube-quality.nix
+++ b/pkgs/applications/video/mpv/scripts/youtube-quality.nix
@@ -21,13 +21,9 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
     mkdir -p $out/share/mpv/scripts
     cp youtube-quality.lua $out/share/mpv/scripts
-  ''
-  + lib.optionalString oscSupport
-    ''
-      cp youtube-quality-osc.lua $out/share/mpv/scripts
-    ''
-  +
-  ''
+  '' + lib.optionalString oscSupport ''
+    cp youtube-quality-osc.lua $out/share/mpv/scripts
+  '' + ''
     runHook postInstall
   '';
 
