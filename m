From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-node-exporter: do not protect home
Date: Tue, 04 Jan 2022 07:16:55 +0000
Message-ID: <153445.patch.e5b24e6da2b6@nixpkgs.nixlore.dev>
In-Reply-To: <153445@nixpkgs.nixlore.dev>
References: <153445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153445/commits/e5b24e6da2b638a4519ba2cda380cfe8d47c2ba2
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set ProtectHome to false for the node exporter. This allows free space
monitoring under /home.
---
 nixos/modules/services/monitoring/prometheus/exporters/node.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/node.nix b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
index 5e5fc7cd5524..417920402f34 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/node.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
@@ -44,6 +44,8 @@ in
       ];
       # The timex collector needs to access clock APIs
       ProtectClock = any (collector: collector == "timex") cfg.disabledCollectors;
+      # Allow space monitoring under /home
+      ProtectHome = true;
     };
   };
 }
