From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterlockscreen: Fix duplicate preInstall hook introduced in #133306
Date: Tue, 10 Aug 2021 19:38:17 +0000
Message-ID: <133417.patch.dbc59a8c8ddf@nixpkgs.nixlore.dev>
In-Reply-To: <133417@nixpkgs.nixlore.dev>
References: <133417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133417/commits/dbc59a8c8ddf7d7e60d59d1fd1ccb46ae80f6df4
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/betterlockscreen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/screensavers/betterlockscreen/default.nix b/pkgs/misc/screensavers/betterlockscreen/default.nix
index 476b2ae872dd..b7f8ce99b533 100644
--- a/pkgs/misc/screensavers/betterlockscreen/default.nix
+++ b/pkgs/misc/screensavers/betterlockscreen/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     cp betterlockscreen $out/bin/betterlockscreen
     wrapProgram "$out/bin/betterlockscreen" --prefix PATH : "$out/bin:${lib.makeBinPath [ bc coreutils i3lock-color gawk gnugrep gnused imagemagick procps xdpyinfo xrandr xset ]}"
 
-    runHook preInstall
+    runHook postInstall
   '';
 
   meta = with lib; {
