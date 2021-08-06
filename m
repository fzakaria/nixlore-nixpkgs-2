From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/devmon: add systemd service"
Date: Fri, 06 Aug 2021 05:45:17 +0000
Message-ID: <132853.patch.8b167a0c110b@nixpkgs.nixlore.dev>
In-Reply-To: <132853@nixpkgs.nixlore.dev>
References: <132853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132853/commits/8b167a0c110bd7c89aba0fa6e75d0d139362ddb3
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1db44c4ff12dfe2e6e825e7e018cc10fc8467fa1.
---
 nixos/modules/programs/udevil.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/programs/udevil.nix b/nixos/modules/programs/udevil.nix
index 25975d88ec86..ba5670f9dfe9 100644
--- a/nixos/modules/programs/udevil.nix
+++ b/nixos/modules/programs/udevil.nix
@@ -10,8 +10,5 @@ in {
 
   config = mkIf cfg.enable {
     security.wrappers.udevil.source = "${lib.getBin pkgs.udevil}/bin/udevil";
-
-    systemd.packages = [ pkgs.udevil ];
-    systemd.services."devmon@".wantedBy = [ "multi-user.target" ];
   };
 }
