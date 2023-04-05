From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vultr-cli: enable tests
Date: Wed, 05 Apr 2023 16:19:40 +0000
Message-ID: <224840.patch.2e4311834db9@nixpkgs.nixlore.dev>
In-Reply-To: <224840@nixpkgs.nixlore.dev>
References: <224840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224840/commits/2e4311834db93d625c7f7ab82983ee09781aa975
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They run just fine.
Seems to be a leftover from #94632 (cea7cd902eb4cd87f0b8eac9ee08f6cd8b92635f), which changed the default of `doCheck` from `false` to `true`
---
 pkgs/development/tools/vultr-cli/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/vultr-cli/default.nix b/pkgs/development/tools/vultr-cli/default.nix
index 6de040eb5f41..dcccf6f00f61 100644
--- a/pkgs/development/tools/vultr-cli/default.nix
+++ b/pkgs/development/tools/vultr-cli/default.nix
@@ -13,8 +13,6 @@ buildGoModule rec {
 
   vendorHash = "sha256-P4xr7zVTwBRVoPxtKn3FNV7Vp6lI4uWdTJyXwex8Fe4=";
 
-  doCheck = false;
-
   meta = with lib; {
     description = "Official command line tool for Vultr services";
     homepage = "https://github.com/vultr/vultr-cli";
