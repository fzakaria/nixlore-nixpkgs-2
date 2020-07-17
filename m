From: "Christian Scott" <cascott1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] remove extraneous gcc and glibc from path
Date: Fri, 17 Jul 2020 06:02:36 +0000
Message-ID: <93329.patch.d8277fcd18a1@nixpkgs.nixlore.dev>
In-Reply-To: <93329@nixpkgs.nixlore.dev>
References: <93329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93329/commits/d8277fcd18a14291b4868e0c5dbabd38680cb082
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gzdoom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index 60a780e6f2cd..9dff74c4270a 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -73,7 +73,7 @@ let
     '';
     
     postInstall = ''
-      patchelf --set-rpath "${SDL2}/lib:${openal}/lib:${fluidsynth_1}/lib:${bzip2}/lib:${zlib}/lib:${libjpeg}/lib:${glibc}/lib:${gcc}/lib:${mpg123}/lib" $out/lib/gzdoom/gzdoom
+      patchelf --set-rpath "${SDL2}/lib:${openal}/lib:${fluidsynth_1}/lib:${bzip2}/lib:${zlib}/lib:${libjpeg}/lib:${mpg123}/lib" $out/lib/gzdoom/gzdoom
     '';
 
     meta = with stdenv.lib; {
