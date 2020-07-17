From: "Derpford" <10187719+Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] `patchelf` is not hyphenated
Date: Fri, 17 Jul 2020 06:02:32 +0000
Message-ID: <93329.patch.717911db0869@nixpkgs.nixlore.dev>
In-Reply-To: <93329@nixpkgs.nixlore.dev>
References: <93329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93329/commits/717911db086996303d21068ab1cadcb67b040697
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whoops
---
 pkgs/games/gzdoom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index e543c32bb816..2afa556285e0 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -73,7 +73,7 @@ let
     '';
     
     postInstall = ''
-      patch-elf --set-rpath "${SDL2}/lib:${openal}/lib:${fluidsynth}/lib:${bzip2}/lib:${zlib}/lib:${libjpeg}/lib:${glibc}/lib:${gcc}/lib:${mpg123}/lib" ${gzdoom}/lib/gzdoom/gzdoom
+      patchelf --set-rpath "${SDL2}/lib:${openal}/lib:${fluidsynth}/lib:${bzip2}/lib:${zlib}/lib:${libjpeg}/lib:${glibc}/lib:${gcc}/lib:${mpg123}/lib" ${gzdoom}/lib/gzdoom/gzdoom
     ''
 
     meta = with stdenv.lib; {
