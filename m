From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytfzf: unbreak on darwin
Date: Thu, 18 May 2023 18:45:29 +0000
Message-ID: <232682.patch.9a530ff00fe3@nixpkgs.nixlore.dev>
In-Reply-To: <232682@nixpkgs.nixlore.dev>
References: <232682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232682/commits/9a530ff00fe313b8cce111d8e1b29c974b8b2602
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ytfzf/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ytfzf/default.nix b/pkgs/tools/misc/ytfzf/default.nix
index af0c01cd318a..060508cd2c1f 100644
--- a/pkgs/tools/misc/ytfzf/default.nix
+++ b/pkgs/tools/misc/ytfzf/default.nix
@@ -9,10 +9,19 @@
 , gnused
 , jq
 , mpv
+, ueberzug
 , ueberzugpp
 , yt-dlp
 }:
 
+let
+  ueberzug' =
+    if ueberzugpp.meta.broken then
+      ueberzug
+    else
+      ueberzugpp;
+in
+
 stdenv.mkDerivation rec {
   pname = "ytfzf";
   version = "2.6.0";
@@ -38,7 +47,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     wrapProgram "$out/bin/ytfzf" \
       --prefix PATH : ${lib.makeBinPath [
-        coreutils curl dmenu fzf gnused jq mpv ueberzugpp yt-dlp
+        coreutils curl dmenu fzf gnused jq mpv ueberzug' yt-dlp
       ]} \
       --set YTFZF_SYSTEM_ADDON_DIR "$out/share/ytfzf/addons"
   '';
