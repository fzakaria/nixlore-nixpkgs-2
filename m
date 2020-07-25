From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tasks/lvm: fix systemd tmpfiles
Date: Sat, 25 Jul 2020 18:46:10 +0000
Message-ID: <93838.patch.2a2b31ba4a7b@nixpkgs.nixlore.dev>
In-Reply-To: <93838@nixpkgs.nixlore.dev>
References: <93838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93838/commits/2a2b31ba4a7b2d6d58837c4ecda07c16cb2529e0
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/lvm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
index b8f7a01e44ed..2c3cc4c5467d 100644
--- a/nixos/modules/tasks/lvm.nix
+++ b/nixos/modules/tasks/lvm.nix
@@ -22,7 +22,7 @@ in {
 
   config = mkMerge [
     (mkIf (!config.boot.isContainer) {
-      environment.etc."tmpfiles.d/lvm2.conf".source = "${cfg.package}/lib/tmpfiles.d/lvm2.conf";
+      systemd.tmpfiles.packages = [ cfg.package.out ];
       environment.systemPackages = [ cfg.package ];
       systemd.packages = [ cfg.package ];
 
