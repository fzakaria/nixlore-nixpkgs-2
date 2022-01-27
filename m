From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Revert "flake.nix: Set nixpkgs.config.path"
Date: Thu, 27 Jan 2022 11:39:38 +0000
Message-ID: <156992.patch.6b9ef93b98c0@nixpkgs.nixlore.dev>
In-Reply-To: <156992@nixpkgs.nixlore.dev>
References: <156992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156992/commits/6b9ef93b98c053ef6390ef96092b3b302773a4aa
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0b222173dba00680074ef9e98a5bad224f62967e.
---
 flake.nix                      | 4 ----
 nixos/modules/misc/nixpkgs.nix | 2 --
 2 files changed, 6 deletions(-)

diff --git a/flake.nix b/flake.nix
index 39553cde0ab5..c2306768d6fe 100644
--- a/flake.nix
+++ b/flake.nix
@@ -48,10 +48,6 @@
                   system.nixos.versionSuffix =
                     ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
                   system.nixos.revision = final.mkIf (self ? rev) self.rev;
-
-                  # NOTE: This assumes that `nixpkgs.config` is _not_ used when
-                  #       nixpkgs.pkgs is set OR _module.args.pkgs is set.
-                  nixpkgs.config.path = self.outPath;
                 }
               ];
           });
diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 14dd1d816dbe..69967c8a7601 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -59,8 +59,6 @@ let
     inherit (cfg) config overlays localSystem crossSystem;
   };
 
-  # NOTE: flake.nix assumes that nixpkgs.config is only used with ../../..
-  #       as nixpkgs.config.path should be equivalent to ../../..
   finalPkgs = if opt.pkgs.isDefined then cfg.pkgs.appendOverlays cfg.overlays else defaultPkgs;
 
 in
