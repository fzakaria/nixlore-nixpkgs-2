From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/50] meme-image-generator: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:48:58 +0000
Message-ID: <199243.patch.a97cb1222a76@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/a97cb1222a7657e5f4e436690dce43bda86ecf08
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/meme-image-generator/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/meme-image-generator/default.nix b/pkgs/applications/graphics/meme-image-generator/default.nix
index 7418aa07c75b..8c826d81fb20 100644
--- a/pkgs/applications/graphics/meme-image-generator/default.nix
+++ b/pkgs/applications/graphics/meme-image-generator/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, updateGolangSysHook
 }:
 
 buildGoModule rec {
@@ -14,7 +15,11 @@ buildGoModule rec {
     sha256 = "089r0v5az2d2njn0s3d3wd0861pcs4slg6zl0rj4cm1k5cj8yd1k";
   };
 
-  vendorSha256 = null;
+  nativeBuildInputs = [ updateGolangSysHook ];
+
+  deleteVendor = true;
+
+  vendorSha256 = "sha256-y+bHei/044vW250DfLxAQpMsLr49vGw75NUxvuREsTQ=";
 
   meta = with lib; {
     description = "A command line utility for creating image macro style memes";
