From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: fix systemd.network.netdevs.<name>.vlanConfig.Id example
Date: Wed, 08 Jul 2020 18:44:34 +0000
Message-ID: <92740.patch.9e5f550af983@nixpkgs.nixlore.dev>
In-Reply-To: <92740@nixpkgs.nixlore.dev>
References: <92740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92740/commits/9e5f550af9836105d01faffecde22cf192e09414
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is passed as integer, not string.

Closes https://github.com/NixOS/nixpkgs/issues/91172.
---
 nixos/modules/system/boot/networkd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index b0545363b330..3ca43a75c26f 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -488,7 +488,7 @@ let
 
     vlanConfig = mkOption {
       default = {};
-      example = { Id = "4"; };
+      example = { Id = 4; };
       type = types.addCheck (types.attrsOf unitOption) checkVlan;
       description = ''
         Each attribute in this set specifies an option in the
