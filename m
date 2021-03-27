From: "thyol" <thyol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] protonmail-bridge: add -j$NIX_BUILD_CORES to make
Date: Sat, 27 Mar 2021 17:27:06 +0000
Message-ID: <117814.patch.9d32a247060c@nixpkgs.nixlore.dev>
In-Reply-To: <117814@nixpkgs.nixlore.dev>
References: <117814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117814/commits/9d32a247060cd328c7a5ff908c57529bf9a871cd
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/protonmail-bridge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
index 363b76efa32a..618234e6ff91 100644
--- a/pkgs/applications/networking/protonmail-bridge/default.nix
+++ b/pkgs/applications/networking/protonmail-bridge/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
     runHook preBuild
 
     patchShebangs ./utils/
-    make BUILD_TIME= build-nogui
+    make BUILD_TIME= -j$NIX_BUILD_CORES build-nogui
 
     runHook postBuild
   '';
