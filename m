From: "YI" <uuuuuu@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: add AF_NETLINK permission to node-exporter netdev
Date: Wed, 16 Feb 2022 08:26:50 +0000
Message-ID: <160292.patch.e8202cf86cb6@nixpkgs.nixlore.dev>
In-Reply-To: <160292@nixpkgs.nixlore.dev>
References: <160292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160292/commits/e8202cf86cb6b8db7f7c70cb8b45748e26877c57
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/exporters/node.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/node.nix b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
index 5e5fc7cd5524..d0068f3ec7f5 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/node.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
@@ -38,7 +38,7 @@ in
       RestrictAddressFamilies = optionals (any (collector: (collector == "logind" || collector == "systemd")) cfg.enabledCollectors) [
         # needs access to dbus via unix sockets (logind/systemd)
         "AF_UNIX"
-      ] ++ optionals (any (collector: (collector == "network_route" || collector == "wifi")) cfg.enabledCollectors) [
+      ] ++ optionals (any (collector: (collector == "netdev" || collector == "network_route" || collector == "wifi")) cfg.enabledCollectors) [
         # needs netlink sockets for wireless collector
         "AF_NETLINK"
       ];
