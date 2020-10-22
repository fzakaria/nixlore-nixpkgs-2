From: =?utf-8?q?Florian_Str=C3=B6ger?= <florian@florianstroeger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: add metrics port to dns service
Date: Thu, 22 Oct 2020 16:24:03 +0000
Message-ID: <101396.patch.a26eb33c094d@nixpkgs.nixlore.dev>
In-Reply-To: <101396@nixpkgs.nixlore.dev>
References: <101396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101396/commits/a26eb33c094d74945de1734e957cdd67cf3084d9
X-GitHub-Login: Preisschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/addons/dns.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/cluster/kubernetes/addons/dns.nix b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
index f12e866930da..16b06479a968 100644
--- a/nixos/modules/services/cluster/kubernetes/addons/dns.nix
+++ b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
@@ -323,6 +323,12 @@ in {
               targetPort = ports.dns;
               protocol = "TCP";
             }
+            {
+              name = "metrics";
+              port = 9153;
+              targetPort = ports.metrics;
+              protocol = "TCP";
+            }
           ];
           selector = { k8s-app = "kube-dns"; };
         };
