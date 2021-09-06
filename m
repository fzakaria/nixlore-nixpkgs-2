From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elasticsearch: update configuration
Date: Mon, 06 Sep 2021 13:29:48 +0000
Message-ID: <136900.patch.41f4fe020d55@nixpkgs.nixlore.dev>
In-Reply-To: <136900@nixpkgs.nixlore.dev>
References: <136900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136900/commits/41f4fe020d55b2900b8f64a3e334fa5bdb7a969b
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- transport.tcp.port -> transport.port https://www.elastic.co/guide/en/elasticsearch/reference/current/breaking-changes-7.1.html
- default to start a single-node cluster https://stackoverflow.com/questions/59350069/elasticsearch-start-up-error-the-default-discovery-settings-are-unsuitable-for
---
 nixos/modules/services/search/elasticsearch.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index 440f34b3dc5c..8cf881d47ad2 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -8,9 +8,10 @@ let
   esConfig = ''
     network.host: ${cfg.listenAddress}
     cluster.name: ${cfg.cluster_name}
+    ${lib.optionalString cfg.single_node "discovery.type: single-node"}
 
     http.port: ${toString cfg.port}
-    transport.tcp.port: ${toString cfg.tcp_port}
+    transport.port: ${toString cfg.tcp_port}
 
     ${cfg.extraConf}
   '';
@@ -77,6 +78,12 @@ in
       type = types.str;
     };
 
+    single_node = mkOption {
+      description = "Start a single-node cluster";
+      default = true;
+      type = types.bool;
+    };
+
     extraConf = mkOption {
       description = "Extra configuration for elasticsearch.";
       default = "";
