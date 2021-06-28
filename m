From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globalprotect-vpn: add missing 'mkIf cfg.enable'
Date: Mon, 28 Jun 2021 01:58:34 +0000
Message-ID: <128473.patch.74281b9faa2f@nixpkgs.nixlore.dev>
In-Reply-To: <128473@nixpkgs.nixlore.dev>
References: <128473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128473/commits/74281b9faa2f5cf64f43573b04e7a30fdf559a80
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spotted by @lopsided98
---
 nixos/modules/services/networking/globalprotect-vpn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/globalprotect-vpn.nix b/nixos/modules/services/networking/globalprotect-vpn.nix
index 80183f55d320..367a42687e13 100644
--- a/nixos/modules/services/networking/globalprotect-vpn.nix
+++ b/nixos/modules/services/networking/globalprotect-vpn.nix
@@ -26,7 +26,7 @@ in
     };
   };
 
-  config = {
+  config = mkIf cfg.enable {
     services.dbus.packages = [ pkgs.globalprotect-openconnect ];
 
     systemd.services.gpservice = {
