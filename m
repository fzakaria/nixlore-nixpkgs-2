From: =?utf-8?q?Jakub_Soko=C5=82owski?= <jakub@status.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-smartctl-exporter: support extraFlags
Date: Wed, 12 Apr 2023 21:06:19 +0000
Message-ID: <225943.patch.3c61665b7f5c@nixpkgs.nixlore.dev>
In-Reply-To: <225943@nixpkgs.nixlore.dev>
References: <225943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225943/commits/3c61665b7f5c8520706e445201b1a6509eb09997
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be ignored currently. Useful for `-verbose` flag.

Signed-off-by: Jakub Sokołowski <jakub@status.im>
---
 .../services/monitoring/prometheus/exporters/smartctl.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
index 0c5648c14149..f80aeae9c6b7 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
@@ -9,7 +9,7 @@ let
     "--smartctl.path=\"${pkgs.smartmontools}/bin/smartctl\" "
     "--smartctl.interval=\"${cfg.maxInterval}\" "
     "${concatMapStringsSep " " (device: "--smartctl.device=${device}") cfg.devices}"
-  ];
+  ] ++ cfg.extraFlags;
 in {
   port = 9633;
 
