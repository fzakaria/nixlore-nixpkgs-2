From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencolorio: move cmake file to correct place
Date: Tue, 17 Jan 2023 02:38:09 +0000
Message-ID: <211177.patch.d107db1cfda1@nixpkgs.nixlore.dev>
In-Reply-To: <211177@nixpkgs.nixlore.dev>
References: <211177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211177/commits/d107db1cfda11eed0af20e8be6f05298e1391c58
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9fa54ab2b851c97b103cf46904b5f664ee949c35)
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
