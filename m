From: "Guido Witmond" <guido@witmond.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] restore bind.nix to its original state
Date: Thu, 13 May 2021 15:09:46 +0000
Message-ID: <122843.patch.f1522f70c4cf@nixpkgs.nixlore.dev>
In-Reply-To: <122843@nixpkgs.nixlore.dev>
References: <122843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122843/commits/f1522f70c4cf9324badf950657ffe23417349662
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index c0954e5dc252..20eef2c3455b 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -209,7 +209,7 @@ in
 
   config = mkIf cfg.enable {
 
-    networking.resolvconf.useLocalResolver = true;
+    networking.resolvconf.useLocalResolver = mkDefault true;
 
     users.users.${bindUser} =
       {
