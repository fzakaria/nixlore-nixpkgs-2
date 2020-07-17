From: "Derpford" <10187719+Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Use patchelf to fix mpg123 issues.
Date: Fri, 17 Jul 2020 06:02:31 +0000
Message-ID: <93329.patch.e0eb8535410b@nixpkgs.nixlore.dev>
In-Reply-To: <93329@nixpkgs.nixlore.dev>
References: <93329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93329/commits/e0eb8535410b64abcf76cff556adfc8d09a17087
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gzdoom apparently doesn't add mpg123's path to its RPATH properly when built. This patchelf call should fix it.
---
 pkgs/games/gzdoom/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index fdbdda2d313e..e543c32bb816 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -71,6 +71,10 @@ let
       mkdir $out/bin
       makeWrapper $out/lib/gzdoom/gzdoom $out/bin/gzdoom
     '';
+    
+    postInstall = ''
+      patch-elf --set-rpath "${SDL2}/lib:${openal}/lib:${fluidsynth}/lib:${bzip2}/lib:${zlib}/lib:${libjpeg}/lib:${glibc}/lib:${gcc}/lib:${mpg123}/lib" ${gzdoom}/lib/gzdoom/gzdoom
+    ''
 
     meta = with stdenv.lib; {
       homepage = "https://github.com/coelckers/gzdoom";
