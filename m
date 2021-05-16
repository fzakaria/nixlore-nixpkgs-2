From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fira-code: don't use variable font
Date: Sun, 16 May 2021 10:36:59 +0000
Message-ID: <123220.patch.856969f14507@nixpkgs.nixlore.dev>
In-Reply-To: <123220@nixpkgs.nixlore.dev>
References: <123220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123220/commits/856969f14507e7bf5bb361ae8942993a3cc401c8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work well with LaTeX because the filename is wrong.
---
 pkgs/data/fonts/fira-code/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/fira-code/default.nix b/pkgs/data/fonts/fira-code/default.nix
index d5c5d0e000a5..8dd0410b51e7 100644
--- a/pkgs/data/fonts/fira-code/default.nix
+++ b/pkgs/data/fonts/fira-code/default.nix
@@ -7,13 +7,12 @@ in fetchzip {
 
   url = "https://github.com/tonsky/FiraCode/releases/download/${version}/Fira_Code_v${version}.zip";
 
-  # only extract the variable font because everything else is a duplicate
   postFetch = ''
     mkdir -p $out/share/fonts
-    unzip -j $downloadedFile '*-VF.ttf' -d $out/share/fonts/truetype
+    unzip -j $downloadedFile 'ttf/*.ttf' -d $out/share/fonts/truetype
   '';
 
-  sha256 = "1wbfjgvr9m5azl5w49y0hpqzgcraw6spd1wnxgxlzfx57x6gcw0k";
+  sha256 = "1mghf53yf6i7xn0gr2ixrd6mr7wcjy1y538i1k92c82qs7y2lb8j";
 
   meta = with lib; {
     homepage = "https://github.com/tonsky/FiraCode";
