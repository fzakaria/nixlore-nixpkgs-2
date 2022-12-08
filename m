From: "Sergey Lukjanov" <me@slukjanov.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-smartctl-exporter: fix nvme scanning
Date: Thu, 08 Dec 2022 18:57:23 +0000
Message-ID: <205165.patch.36256aeaa2fd@nixpkgs.nixlore.dev>
In-Reply-To: <205165@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165/commits/36256aeaa2fded21257127a9c1d17d6299ef9395
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed a few times, it seems to be the only way to make smartctl
work for NVMe devices and so enabling it when smartctl exporter is
enabled.

https://github.com/NixOS/nixpkgs/commit/12c26aca1fd55ab99f831bedc865a626eee39f80
---
 nixos/modules/services/monitoring/prometheus/exporters.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 8bb017894ee2..518b25d06da2 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -191,6 +191,9 @@ let
         "ip46tables -A nixos-fw ${conf.firewallFilter} "
         "-m comment --comment ${name}-exporter -j nixos-fw-accept"
       ]);
+      services.udev.extraRules = mkIf ("${name}" == "smartctl") ''
+        SUBSYSTEM=="nvme", KERNEL=="nvme[0-9]*", GROUP="disk"
+      '';
       systemd.services."prometheus-${name}-exporter" = mkMerge ([{
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
