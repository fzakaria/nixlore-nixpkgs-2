From: "Benjamin Staffin" <bstaffin@singlestore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/hddfancontrol: missed a few code review tweaks
Date: Thu, 24 Aug 2023 14:41:11 +0000
Message-ID: <251184.patch.5a5adfdbd54b@nixpkgs.nixlore.dev>
In-Reply-To: <251184@nixpkgs.nixlore.dev>
References: <251184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251184/commits/5a5adfdbd54bf7a877be7e261db66a7bc6e81c25
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on https://github.com/NixOS/nixpkgs/pull/239801#pullrequestreview-1498132501
---
 nixos/modules/services/hardware/hddfancontrol.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
index 463f63cc4940f..f472b5774cbf6 100644
--- a/nixos/modules/services/hardware/hddfancontrol.nix
+++ b/nixos/modules/services/hardware/hddfancontrol.nix
@@ -8,7 +8,7 @@ in
 {
   options = {
 
-    services.hddfancontrol.enable = lib.mkEnableOption "hddfancontrol daemon";
+    services.hddfancontrol.enable = lib.mkEnableOption (lib.mdDoc "hddfancontrol daemon");
 
     services.hddfancontrol.disks = lib.mkOption {
       type = with types; listOf path;
@@ -58,7 +58,6 @@ in
       systemd.packages = [pkgs.hddfancontrol];
 
       systemd.services.hddfancontrol = {
-        enable = true;
         wantedBy = [ "multi-user.target" ];
         environment.HDDFANCONTROL_ARGS = lib.escapeShellArgs args;
       };
