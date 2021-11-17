From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] etcd: use new env vars on tests
Date: Wed, 17 Nov 2021 01:06:38 +0000
Message-ID: <146331.patch.8cb726d74655@nixpkgs.nixlore.dev>
In-Reply-To: <146331@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331/commits/8cb726d746552872ee1e7bb84455b8f033f04b60
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/etcd-cluster.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/etcd-cluster.nix b/nixos/tests/etcd-cluster.nix
index 410cb654794f..784a5f0f4de7 100644
--- a/nixos/tests/etcd-cluster.nix
+++ b/nixos/tests/etcd-cluster.nix
@@ -86,10 +86,11 @@ import ./make-test-python.nix ({ pkgs, ... } : let
     };
 
     environment.variables = {
-      ETCDCTL_CERT_FILE = "${etcd_client_cert}";
-      ETCDCTL_KEY_FILE = "${etcd_client_key}";
-      ETCDCTL_CA_FILE = "${ca_pem}";
+      ETCDCTL_CERT = "${etcd_client_cert}";
+      ETCDCTL_KEY = "${etcd_client_key}";
+      ETCDCTL_CACERT = "${ca_pem}";
       ETCDCTL_PEERS = "https://127.0.0.1:2379";
+      ETCDCTL_API = "3";
     };
 
     networking.firewall.allowedTCPPorts = [ 2380 ];
