From: "Nipe Setiawan Harefa" <nipeharefa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] air: add version to ldflags
Date: Sun, 28 Aug 2022 10:32:20 +0000
Message-ID: <188604.patch.1729dc31de14@nixpkgs.nixlore.dev>
In-Reply-To: <188604@nixpkgs.nixlore.dev>
References: <188604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188604/commits/1729dc31de14ee9705e6ed64787987672cef8a10
X-GitHub-Login: nipeharefa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/air/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/air/default.nix b/pkgs/development/tools/air/default.nix
index 96fbdaa5d6a0..3b4103626b8b 100644
--- a/pkgs/development/tools/air/default.nix
+++ b/pkgs/development/tools/air/default.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-+hZpCIDASPerI7Wetpx+ah2H5ODjoeyoqUi+uFwR/9A=";
 
+   ldflags = [ "-s" "-w" "-X=main.airVersion=${version}" ];
+
   subPackages = [ "." ];
 
   meta = with lib; {
