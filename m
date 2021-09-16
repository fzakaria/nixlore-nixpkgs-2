From: "Jonas Juselius" <jonas.juselius@itpartner.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubelet: Disable cgroupsv2 for kubelet hosts
Date: Thu, 16 Sep 2021 11:14:33 +0000
Message-ID: <138125.patch.e922fad91498@nixpkgs.nixlore.dev>
In-Reply-To: <138125@nixpkgs.nixlore.dev>
References: <138125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138125/commits/e922fad91498310b2a169303d4510d325d979d2e
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/kubelet.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 51b2b5f6eb0d..a5158369e09a 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -258,6 +258,8 @@ in
         "net.bridge.bridge-nf-call-ip6tables" = 1;
       };
 
+      systemd.enableUnifiedCgroupHierarchy = false; # true breaks node memory metrics
+
       systemd.services.kubelet = {
         description = "Kubernetes Kubelet Service";
         wantedBy = [ "kubernetes.target" ];
