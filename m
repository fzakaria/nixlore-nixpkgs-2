From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] prismlauncher: simplify postUnpack
Date: Fri, 26 May 2023 00:48:26 +0000
Message-ID: <234104.patch.58a983ca9d36@nixpkgs.nixlore.dev>
In-Reply-To: <234104@nixpkgs.nixlore.dev>
References: <234104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234104/commits/58a983ca9d366761797de38f044be30b8dc0914d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit fa7b31cf86937f9be2eccf41265c947a35213554)
---
 pkgs/games/prismlauncher/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
index 58d4e4adfa81..2761ab22f907 100644
--- a/pkgs/games/prismlauncher/default.nix
+++ b/pkgs/games/prismlauncher/default.nix
@@ -47,10 +47,7 @@ stdenv.mkDerivation rec {
 
   postUnpack = ''
     rm -rf source/libraries/libnbtplusplus
-    mkdir source/libraries/libnbtplusplus
-    ln -s ${libnbtplusplus}/* source/libraries/libnbtplusplus
-    chmod -R +r+w source/libraries/libnbtplusplus
-    chown -R $USER: source/libraries/libnbtplusplus
+    ln -s ${libnbtplusplus} source/libraries/libnbtplusplus
   '';
 
   dontWrapQtApps = true;
