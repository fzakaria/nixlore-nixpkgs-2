From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forge-mtg: be less verbose when building
Date: Mon, 29 Aug 2022 05:49:15 +0000
Message-ID: <188765.patch.827e41197777@nixpkgs.nixlore.dev>
In-Reply-To: <188765@nixpkgs.nixlore.dev>
References: <188765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188765/commits/827e411977772bd7c5d204b55e4fe016088cd504
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by Sandro.
---
 pkgs/games/forge-mtg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/forge-mtg/default.nix b/pkgs/games/forge-mtg/default.nix
index 5d88e8777e63..61e86445fe4d 100644
--- a/pkgs/games/forge-mtg/default.nix
+++ b/pkgs/games/forge-mtg/default.nix
@@ -64,8 +64,8 @@ in stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    mkdir -pv $out/{bin,share/forge}
-    cp -av \
+    mkdir -p $out/bin $out/share/forge
+    cp -a \
       forge-gui-desktop/target/forge.sh \
       forge-gui-desktop/target/forge-gui-desktop-${version}-jar-with-dependencies.jar \
       forge-adventure/target/forge-adventure.sh \
