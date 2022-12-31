From: "Ming Di Leom" <43627182+curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/i2pd: disable ssu by default
Date: Sat, 31 Dec 2022 04:17:18 +0000
Message-ID: <208451.patch.4c3e0e6cf3da@nixpkgs.nixlore.dev>
In-Reply-To: <208451@nixpkgs.nixlore.dev>
References: <208451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208451/commits/4c3e0e6cf3dad94ec96d58659f3e26353d7f65f7
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SSU2 is enabled and SSU is disabled by default in v2.44.0
https://github.com/PurpleI2P/i2pd/releases/tag/2.44.0
---
 nixos/modules/services/networking/i2pd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index cc211a76c021..d29f0eed2c02 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -348,7 +348,7 @@ in
       };
 
       ntcp = mkEnableTrueOption "ntcp";
-      ssu = mkEnableTrueOption "ssu";
+      ssu = mkEnableOption (lib.mdDoc "SSU");
 
       ssu2.enable = mkEnableTrueOption "SSU2";
       ssu2.published = mkEnableTrueOption (lib.mdDoc "SSU2 publication");
