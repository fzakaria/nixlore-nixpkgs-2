From: "Yuchen Guo" <yguo@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i2pd: sync module option with upstream
Date: Wed, 20 Sep 2023 23:10:21 +0000
Message-ID: <256409.patch.a5072675be87@nixpkgs.nixlore.dev>
In-Reply-To: <256409@nixpkgs.nixlore.dev>
References: <256409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256409/commits/a5072675be877311bf4e51f55c4eac45dcde599e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add critical and none loglevels, see contrib/i2pd.conf
and https://github.com/PurpleI2P/i2pd/pull/1910/

Signed-off-by: Yuchen Guo <yguo@posteo.net>
---
 nixos/modules/services/networking/i2pd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index c940324ad096..c2212ca44863 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -254,7 +254,7 @@ in
       };
 
       logLevel = mkOption {
-        type = types.enum ["debug" "info" "warn" "error"];
+        type = types.enum ["debug" "info" "warn" "error" "critical" "none"];
         default = "error";
         description = lib.mdDoc ''
           The log level. {command}`i2pd` defaults to "info"
