From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kubernetes: add cni-plugin-flannel to kubelet.cni.packages
Date: Sun, 12 Sep 2021 01:08:48 +0000
Message-ID: <137457.patch.47beb98305ec@nixpkgs.nixlore.dev>
In-Reply-To: <137457@nixpkgs.nixlore.dev>
References: <137457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137457/commits/47beb98305ec7583b836ca4c150c58421415b92e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the flannel plugin was removed from `cni-plugins` in ee8ed2cd8d4e1735682116532ffca669acc9e5af
---
 nixos/modules/services/cluster/kubernetes/kubelet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 08f5cdfdf334..51b2b5f6eb0d 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -343,7 +343,7 @@ in
       };
 
       # Allways include cni plugins
-      services.kubernetes.kubelet.cni.packages = [pkgs.cni-plugins];
+      services.kubernetes.kubelet.cni.packages = [pkgs.cni-plugins pkgs.cni-plugin-flannel];
 
       boot.kernelModules = ["br_netfilter" "overlay"];
 
