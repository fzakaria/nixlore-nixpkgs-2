From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nixos/amazon-image: (temporarily) use fixed disk size again"
Date: Sat, 24 Apr 2021 02:41:04 +0000
Message-ID: <120487.patch.f521b12b0ed0@nixpkgs.nixlore.dev>
In-Reply-To: <120487@nixpkgs.nixlore.dev>
References: <120487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120487/commits/f521b12b0ed0a5ec96153542bea5705cb1a2b470
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6a8359a92ab501ae62739e9d3302f48e3e73c750.
---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index b05467fb9b89..653744986d13 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -41,8 +41,7 @@ in {
 
     sizeMB = mkOption {
       type = with types; either (enum [ "auto" ]) int;
-      # TODO(lukegb): this should be "auto"; see #120473
-      default = if config.ec2.hvm then 2048 else 8192;
+      default = "auto";
       example = 8192;
       description = "The size in MB of the image";
     };
