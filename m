From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos/cloud-init: don't disable networkd
Date: Wed, 23 Nov 2022 09:37:12 +0000
Message-ID: <202488.patch.71a2e741ba12@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488/commits/71a2e741ba12afe16ededa4282a1d0b05561d446
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/cloud-init.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/cloud-init.nix b/nixos/modules/services/system/cloud-init.nix
index 30b2ca568e12..f2402ea53f30 100644
--- a/nixos/modules/services/system/cloud-init.nix
+++ b/nixos/modules/services/system/cloud-init.nix
@@ -121,7 +121,8 @@ in
 
     environment.etc."cloud/cloud.cfg".text = cfg.config;
 
-    systemd.network.enable = cfg.network.enable;
+    # Enable networkd if we're supposed to configure the network, but don't disable it otherwise
+    systemd.network.enable = mkIf cfg.network.enable true;
 
     systemd.services.cloud-init-local =
       { description = "Initial cloud-init job (pre-networking)";
