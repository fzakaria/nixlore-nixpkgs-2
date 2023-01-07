From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencolorio: move cmake file to correct place
Date: Sat, 07 Jan 2023 20:06:32 +0000
Message-ID: <209550.patch.9fa54ab2b851@nixpkgs.nixlore.dev>
In-Reply-To: <209550@nixpkgs.nixlore.dev>
References: <209550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209550/commits/9fa54ab2b851c97b103cf46904b5f664ee949c35
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencolorio/1.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencolorio/1.x.nix b/pkgs/development/libraries/opencolorio/1.x.nix
index 8f05f962a08e..2941a1a1e7ce 100644
--- a/pkgs/development/libraries/opencolorio/1.x.nix
+++ b/pkgs/development/libraries/opencolorio/1.x.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     moveToOutput bin "$bin"
     moveToOutput cmake "$dev"
-    moveToOutput OpenColorIOConfig.cmake "$dev"
+    mv $out/OpenColorIOConfig.cmake $dev/cmake/
 
     substituteInPlace "$dev/cmake/OpenColorIO-release.cmake" \
       --replace "$out/bin" "$bin/bin"
