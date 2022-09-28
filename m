From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes/kubelet: remove domain concatenation if domain is defined
Date: Wed, 28 Sep 2022 00:00:52 +0000
Message-ID: <193258.patch.3f9bd6525486@nixpkgs.nixlore.dev>
In-Reply-To: <193258@nixpkgs.nixlore.dev>
References: <193258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193258/commits/3f9bd6525486bca329a690231ac209a0fe2a3e0a
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/modules/services/cluster/kubernetes/kubelet.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index ae9548bdba22..4e5aaf2e717a 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -357,9 +357,6 @@ in
 
       boot.kernelModules = ["br_netfilter" "overlay"];
 
-      services.kubernetes.kubelet.hostname = with config.networking;
-        mkDefault (hostName + optionalString (domain != null) ".${domain}");
-
       services.kubernetes.pki.certs = with top.lib; {
         kubelet = mkCert {
           name = "kubelet";
