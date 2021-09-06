From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elasticsearch: auto_import_dangling_indices in single-node mode
Date: Mon, 06 Sep 2021 13:29:49 +0000
Message-ID: <136900.patch.3af9f17a7be2@nixpkgs.nixlore.dev>
In-Reply-To: <136900@nixpkgs.nixlore.dev>
References: <136900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136900/commits/3af9f17a7be235ae73b8c01b340adadeeca1c303
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/elasticsearch.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index 8cf881d47ad2..1d7a28d5d245 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -8,7 +8,10 @@ let
   esConfig = ''
     network.host: ${cfg.listenAddress}
     cluster.name: ${cfg.cluster_name}
-    ${lib.optionalString cfg.single_node "discovery.type: single-node"}
+    ${lib.optionalString cfg.single_node ''
+      discovery.type: single-node
+      gateway.auto_import_dangling_indices: true
+    ''}
 
     http.port: ${toString cfg.port}
     transport.port: ${toString cfg.tcp_port}
