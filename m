From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/self-deploy: add tar to path.
Date: Mon, 12 Sep 2022 16:15:46 +0000
Message-ID: <190947.patch.f0f4ad0cb072@nixpkgs.nixlore.dev>
In-Reply-To: <190947@nixpkgs.nixlore.dev>
References: <190947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190947/commits/f0f4ad0cb0723e8962e18d1fa805df6a80029483
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it was missing, and the service would fail.
---
 nixos/modules/services/system/self-deploy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index a508cecef26c..db7b24f0829e 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -139,6 +139,7 @@ in
 
       path = with pkgs; [
         git
+        gnutar
         nix
       ] ++ lib.optionals (cfg.switchCommand == "boot") [ systemd ];
 
