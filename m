From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cnping: add package option
Date: Tue, 14 Feb 2023 23:58:58 +0000
Message-ID: <216398.patch.365ce575ea09@nixpkgs.nixlore.dev>
In-Reply-To: <216398@nixpkgs.nixlore.dev>
References: <216398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216398/commits/365ce575ea09d8c3dda55b42de8d9b7eddcd824e
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/cnping.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/cnping.nix b/nixos/modules/programs/cnping.nix
index d3cf659d4297..c73213f54f08 100644
--- a/nixos/modules/programs/cnping.nix
+++ b/nixos/modules/programs/cnping.nix
@@ -9,12 +9,18 @@ in
   options = {
     programs.cnping = {
       enable = mkEnableOption (lib.mdDoc "Whether to install a setcap wrapper for cnping");
+      package = mkOption {
+        default = pkgs.cnping;
+        type = types.package;
+        defaultText = literalExpression "pkgs.cnping";
+        description = lib.mdDoc "cnping derivation to use";
+      };
     };
   };
 
   config = mkIf cfg.enable {
     security.wrappers.cnping = {
-      source = "${pkgs.cnping}/bin/cnping";
+      source = "${cfg.package}/bin/cnping";
       capabilities = "cap_net_raw+ep";
     };
   };
