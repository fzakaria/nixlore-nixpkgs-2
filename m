From: "Bart Bakker" <bart@thesoftwarecraft.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft: fix JAVA_HOME
Date: Sun, 06 Dec 2020 13:47:28 +0000
Message-ID: <106065.patch.0451efc553d9@nixpkgs.nixlore.dev>
In-Reply-To: <106065@nixpkgs.nixlore.dev>
References: <106065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106065/commits/0451efc553d973de21d69053828e41f7f97934a6
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JAVA_HOME should point to the root directory of the JRE, not the `bin` folder.
---
 pkgs/games/minecraft/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
index 03abcb151bc1..82c9ecfa753a 100644
--- a/pkgs/games/minecraft/default.nix
+++ b/pkgs/games/minecraft/default.nix
@@ -138,7 +138,7 @@ stdenv.mkDerivation rec {
     makeWrapper $out/opt/minecraft-launcher/minecraft-launcher $out/bin/minecraft-launcher \
       --prefix LD_LIBRARY_PATH : ${envLibPath} \
       --prefix PATH : ${stdenv.lib.makeBinPath [ jre ]} \
-      --set JAVA_HOME ${stdenv.lib.makeBinPath [ jre ]} \
+      --set JAVA_HOME ${stdenv.lib.getBin jre} \
       --run "cd /tmp" \
       "''${gappsWrapperArgs[@]}"
   '';
