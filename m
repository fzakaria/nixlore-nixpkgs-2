From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] Simplify module cfg
Date: Fri, 30 Jul 2021 15:25:57 +0000
Message-ID: <132082.patch.4bedb10de70b@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/4bedb10de70b2322b97e28a61f7072b9742ad1a2
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index e0e410c46c9f..88a1f640f7a0 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -6,11 +6,7 @@ let
   cfg = config.services.nordvpn;
   package = pkgs.nordvpn;
 in {
-  options = {
-    services.nordvpn = {
-      enable = mkEnableOption "nordvpn";
-    };
-  };
+  options.services.nordvpn.enable = mkEnableOption "nordvpn";
 
   config = mkIf cfg.enable {
     boot.kernelModules = [ "tun" ];
