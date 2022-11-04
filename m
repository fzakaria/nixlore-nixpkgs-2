From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] networkmanager.nix: rename networking.networkmanager to services.networkmanager
Date: Fri, 04 Nov 2022 09:57:43 +0000
Message-ID: <199494.patch.1d15b82880fd@nixpkgs.nixlore.dev>
In-Reply-To: <199494@nixpkgs.nixlore.dev>
References: <199494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199494/commits/1d15b82880fd593f0e4f7416845eaa4e4fb780d8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 4d876770e2ae..c841692e9e4b 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -3,7 +3,7 @@
 with lib;
 
 let
-  cfg = config.networking.networkmanager;
+  cfg = config.services.networkmanager;
 
   delegateWireless = config.networking.wireless.enable == true && cfg.unmanaged != [];
 
@@ -364,7 +364,7 @@ in {
 
           If you enable this option the
           `networkmanager_strongswan` plugin will be added to
-          the {option}`networking.networkmanager.plugins` option
+          the {option}`services.networkmanager.plugins` option
           so you don't need to to that yourself.
         '';
       };
@@ -410,7 +410,7 @@ in {
     assertions = [
       { assertion = config.networking.wireless.enable == true -> cfg.unmanaged != [];
         message = ''
-          You can not use networking.networkmanager with networking.wireless.
+          You can not use services.networkmanager with networking.wireless.
           Except if you mark some interfaces as <literal>unmanaged</literal> by NetworkManager.
         '';
       }
