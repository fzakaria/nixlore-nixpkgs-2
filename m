From: "Charlie Moog" <moogcharlie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] firewall: fixup warning
Date: Sat, 20 Aug 2022 20:21:59 +0000
Message-ID: <187637.patch.d98629429db0@nixpkgs.nixlore.dev>
In-Reply-To: <187637@nixpkgs.nixlore.dev>
References: <187637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187637/commits/d98629429db0eb1361bfeaa6a440e19e30885fd8
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewall.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 0f87bb578c5e..b8bbdead3557 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -536,7 +536,7 @@ in
   config = mkIf cfg.enable {
 
     warnings =
-      if (config.services.networking.firewall.enable && config.virtualisation.docker.enable)
+      if config.virtualisation.docker.enable
       then [
         ''You have enabled `networking.firewall` and `virtualisation.docker`. Be aware that `docker`
         does not abide by the network firewall policies and may expose ports.''
