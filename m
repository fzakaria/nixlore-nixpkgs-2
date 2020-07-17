From: "Derpford" <10187719+Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Use $out instead of ${gzdoom}
Date: Fri, 17 Jul 2020 06:02:33 +0000
Message-ID: <93329.patch.0702291bffb2@nixpkgs.nixlore.dev>
In-Reply-To: <93329@nixpkgs.nixlore.dev>
References: <93329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93329/commits/0702291bffb2d2dbb1bb73c311865718de44f98c
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postInstall won't have a ${gzdoom} when it's inside the gzdoom derivation.
---
 pkgs/games/gzdoom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index 2afa556285e0..bfeabdeca8c8 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -73,7 +73,7 @@ let
     '';
     
     postInstall = ''
-      patchelf --set-rpath "${SDL2}/lib:${openal}/lib:${fluidsynth}/lib:${bzip2}/lib:${zlib}/lib:${libjpeg}/lib:${glibc}/lib:${gcc}/lib:${mpg123}/lib" ${gzdoom}/lib/gzdoom/gzdoom
+      patchelf --set-rpath "${SDL2}/lib:${openal}/lib:${fluidsynth}/lib:${bzip2}/lib:${zlib}/lib:${libjpeg}/lib:${glibc}/lib:${gcc}/lib:${mpg123}/lib" $out/lib/gzdoom/gzdoom
     ''
 
     meta = with stdenv.lib; {
