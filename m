From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] keepalived: fixup `virtualRouterId` documentation
Date: Sat, 15 Jul 2023 17:19:32 +0000
Message-ID: <243684.patch.c8920fc6d989@nixpkgs.nixlore.dev>
In-Reply-To: <243684@nixpkgs.nixlore.dev>
References: <243684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243684/commits/c8920fc6d989807ccb3ba577c6a3e6d0b7258f17
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Router id 0 is an invalid option with keepalived
---
 .../services/networking/keepalived/vrrp-instance-options.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix b/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix
index 20e5558d7829..5d69963d2047 100644
--- a/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix
+++ b/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix
@@ -24,7 +24,7 @@ with lib;
     virtualRouterId = mkOption {
       type = types.int;
       description = lib.mdDoc ''
-        Arbitrary unique number 0..255. Used to differentiate multiple instances
+        Arbitrary unique number 1..255. Used to differentiate multiple instances
         of vrrpd running on the same NIC (and hence same socket).
       '';
     };
