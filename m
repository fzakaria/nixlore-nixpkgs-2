From: "Soi Le Dit" <30585327+soulsoiledit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multimc: remove root directory flag
Date: Sun, 15 Nov 2020 18:31:03 +0000
Message-ID: <103927.patch.9f27b8fcbf8b@nixpkgs.nixlore.dev>
In-Reply-To: <103927@nixpkgs.nixlore.dev>
References: <103927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103927/commits/9f27b8fcbf8b4edf27661bafe4396333358b7d69
X-GitHub-Login: soulsoiledit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MultiMC already uses $XDG_DATA_HOME/multimc and $HOME/.multimc as default root directories
---
 pkgs/games/multimc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index 472a8b2966c8..c114afe9a8e3 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -25,7 +25,7 @@ in mkDerivation rec {
     install -Dm755 ../application/package/linux/multimc.desktop $out/share/applications/multimc.desktop
 
     # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
-    wrapProgram $out/bin/multimc --add-flags "-d \$HOME/.multimc/" --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${libpath} --prefix PATH : ${jdk}/bin/:${xorg.xrandr}/bin/
+    wrapProgram $out/bin/multimc --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${libpath} --prefix PATH : ${jdk}/bin/:${xorg.xrandr}/bin/
   '';
 
   meta = with stdenv.lib; {
