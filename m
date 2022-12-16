From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] lpairs2: add updateScript
Date: Fri, 16 Dec 2022 13:16:21 +0000
Message-ID: <206398.patch.848ec40f5ccf@nixpkgs.nixlore.dev>
In-Reply-To: <206398@nixpkgs.nixlore.dev>
References: <206398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206398/commits/848ec40f5ccf090e26d32f591d9ec0218c1ead09
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lgames/lpairs2/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/games/lgames/lpairs2/default.nix b/pkgs/games/lgames/lpairs2/default.nix
index 394b690b63dd..977c640d863b 100644
--- a/pkgs/games/lgames/lpairs2/default.nix
+++ b/pkgs/games/lgames/lpairs2/default.nix
@@ -5,6 +5,7 @@
 , SDL2_image
 , SDL2_mixer
 , SDL2_ttf
+, directoryListingUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,12 @@ stdenv.mkDerivation rec {
     SDL2_ttf
   ];
 
+  passthru.updateScript = directoryListingUpdater {
+    inherit pname version;
+    url = "https://lgames.sourceforge.io/LPairs/";
+    extraRegex = "(?!.*-win(32|64)).*";
+  };
+
   meta = with lib; {
     broken = stdenv.isDarwin;
     homepage = "http://lgames.sourceforge.net/LPairs/";
