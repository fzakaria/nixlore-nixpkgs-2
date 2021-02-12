From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-ga: add statedir option
Date: Fri, 12 Feb 2021 08:44:07 +0000
Message-ID: <112873.patch.fee9167184c1@nixpkgs.nixlore.dev>
In-Reply-To: <112873@nixpkgs.nixlore.dev>
References: <112873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112873/commits/fee9167184c1ccd3a65424d0fc353225e46400f8
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-guest-agent.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-guest-agent.nix b/nixos/modules/virtualisation/qemu-guest-agent.nix
index 6a735f451a7e..b4bffae1c6df 100644
--- a/nixos/modules/virtualisation/qemu-guest-agent.nix
+++ b/nixos/modules/virtualisation/qemu-guest-agent.nix
@@ -17,6 +17,11 @@ in {
         default = pkgs.qemu.ga;
         description = "The QEMU guest agent package.";
       };
+      stateDir = mkOption {
+        type = types.path;
+        default = "/var/run";
+        description = "Absolute path where qemu-ga stores state information";
+      };
   };
 
   config = mkIf cfg.enable (
@@ -30,7 +35,7 @@ in {
       systemd.services.qemu-guest-agent = {
         description = "Run the QEMU Guest Agent";
         serviceConfig = {
-          ExecStart = "${cfg.package}/bin/qemu-ga";
+          ExecStart = "${cfg.package}/bin/qemu-ga --statedir ${cfg.stateDir}";
           Restart = "always";
           RestartSec = 0;
         };
