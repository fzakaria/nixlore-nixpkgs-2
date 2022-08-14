From: "ppom" <ppom@ppom.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Reduce clickhouse verbosity
Date: Sun, 14 Aug 2022 14:29:27 +0000
Message-ID: <186667.patch.14c95872e157@nixpkgs.nixlore.dev>
In-Reply-To: <186667@nixpkgs.nixlore.dev>
References: <186667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186667/commits/14c95872e157c1b2d36eb6cc9946dac617dd5e15
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clickhouse default configuration has a very verbose level.

Reduce verbosity level from 8 to 5
---
 nixos/modules/services/databases/clickhouse.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
index 01290f2b2cbb..50cbf588e1ef 100644
--- a/nixos/modules/services/databases/clickhouse.nix
+++ b/nixos/modules/services/databases/clickhouse.nix
@@ -66,6 +66,15 @@ with lib;
       "clickhouse-server/users.xml" = {
         source = "${cfg.package}/etc/clickhouse-server/users.xml";
       };
+      "clickhouse-server/config.d/logging.xml" = {
+        text = ''
+          <clickhouse>
+            <logger>
+              <level>notice</level>
+            <logger>
+          </clickhouse>
+        '';
+      };
     };
 
     environment.systemPackages = [ cfg.package ];
