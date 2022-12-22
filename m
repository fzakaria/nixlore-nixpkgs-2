From: "360ied" <19516527+360ied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] classicube: move runHook postInstall
Date: Thu, 22 Dec 2022 15:34:21 +0000
Message-ID: <207282.patch.cb7ce15ad123@nixpkgs.nixlore.dev>
In-Reply-To: <207282@nixpkgs.nixlore.dev>
References: <207282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207282/commits/cb7ce15ad1238439baf62a3823e6fdac15111ce5
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/classicube/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
index 07eded71e7b8..06c914e56f1b 100644
--- a/pkgs/games/classicube/default.nix
+++ b/pkgs/games/classicube/default.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
+
     mkdir -p "$out/bin"
     cp 'src/ClassiCube' "$out/bin"
     # ClassiCube puts downloaded resources
@@ -90,10 +91,11 @@ stdenv.mkDerivation rec {
     wrapProgram "$out/bin/ClassiCube" \
       --run 'mkdir -p "$HOME/.local/share/ClassiCube"' \
       --run 'cd       "$HOME/.local/share/ClassiCube"'
-    runHook postInstall
 
     mkdir -p "$out/share/icons/hicolor/256x256/apps"
     cp misc/CCicon.png "$out/share/icons/hicolor/256x256/apps"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
