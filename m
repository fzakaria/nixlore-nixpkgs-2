From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/k3s: add ip_conntrack to kernel modules
Date: Fri, 25 Sep 2020 12:14:03 +0000
Message-ID: <98743.patch.72948af0a007@nixpkgs.nixlore.dev>
In-Reply-To: <98743@nixpkgs.nixlore.dev>
References: <98743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98743/commits/72948af0a007d8697d203d607fd6f666010469ed
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/k3s/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 2e8bf20a68fc..e9460ca32761 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -75,6 +75,8 @@ in
     virtualisation.docker = mkIf cfg.docker {
       enable = mkDefault true;
     };
+    
+    boot.kernelModules = [ "ip_conntrack" ];
 
     systemd.services.k3s = {
       description = "k3s service";
