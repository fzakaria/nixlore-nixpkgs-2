From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: fix missing port if advertiseAddress specified
Date: Thu, 01 Oct 2020 04:30:27 +0000
Message-ID: <99226.patch.81329a6c77b2@nixpkgs.nixlore.dev>
In-Reply-To: <99226@nixpkgs.nixlore.dev>
References: <99226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99226/commits/81329a6c77b24b1f29864c4e2d5ad96a9f0a7dad
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 3a11a6513a49..37e125e6b449 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -280,7 +280,7 @@ in {
       services.kubernetes.addons.dns.enable = mkDefault true;
 
       services.kubernetes.apiserverAddress = mkDefault ("https://${if cfg.apiserver.advertiseAddress != null
-                          then cfg.apiserver.advertiseAddress
+                          then "${cfg.apiserver.advertiseAddress}:${toString cfg.apiserver.securePort}"
                           else "${cfg.masterAddress}:${toString cfg.apiserver.securePort}"}");
     })
   ];
