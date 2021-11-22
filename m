From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! nixos/podman: Fix AppArmor support
Date: Mon, 22 Nov 2021 05:18:44 +0000
Message-ID: <146969.patch.edfb8a3c51d0@nixpkgs.nixlore.dev>
In-Reply-To: <146969@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969/commits/edfb8a3c51d01a7a32e62758fc83dcd40744c193
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/podman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index a61c090bd475..9b3da750464a 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -94,7 +94,8 @@ in
 
     extraPackages = mkOption {
       type = with types; listOf package;
-      default = [ ];
+      default = [ ]
+        ++ lib.optional config.security.apparmor.enable pkgs.apparmor-parser;
       example = lib.literalExpression ''
         [
           pkgs.gvisor
@@ -127,7 +128,6 @@ in
   config = lib.mkIf cfg.enable (lib.mkMerge [
     {
       environment.systemPackages = [ cfg.package ]
-        ++ lib.optional config.security.apparmor.enable pkgs.apparmor-parser
         ++ lib.optional cfg.dockerCompat dockerCompat;
 
       environment.etc."cni/net.d/87-podman-bridge.conflist".source = net-conflist;
