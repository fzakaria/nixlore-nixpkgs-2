From: "polygon" <polygon@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metal-cli: Fix build
Date: Sat, 06 Nov 2021 23:12:34 +0000
Message-ID: <144947.patch.84b960ca01df@nixpkgs.nixlore.dev>
In-Reply-To: <144947@nixpkgs.nixlore.dev>
References: <144947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144947/commits/84b960ca01dfbf6e40148698f8cdc999d6615804
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/metal-cli/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/tools/metal-cli/default.nix b/pkgs/development/tools/metal-cli/default.nix
index 92aca00259fe..c5488cdb900a 100644
--- a/pkgs/development/tools/metal-cli/default.nix
+++ b/pkgs/development/tools/metal-cli/default.nix
@@ -13,10 +13,6 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-ifSfeJjrZI1Hrsq64zAGBiLVc8GKvq+Ddg26gQooyTs=";
 
-  postInstall = ''
-    ln -s $out/bin/metal-cli $out/bin/metal
-  '';
-
   doCheck = false;
 
   meta = with lib; {
