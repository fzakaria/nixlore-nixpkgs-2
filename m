From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prometheus-podman-exporter: remove nixos module for now
Date: Mon, 07 Nov 2022 21:23:45 +0000
Message-ID: <200087.patch.c1a5b9c34c36@nixpkgs.nixlore.dev>
In-Reply-To: <200087@nixpkgs.nixlore.dev>
References: <200087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200087/commits/c1a5b9c34c3606513353a738b6dd7de83f842025
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 -
 .../prometheus/exporters/podman.nix           | 19 -------------------
 2 files changed, 20 deletions(-)
 delete mode 100644 nixos/modules/services/monitoring/prometheus/exporters/podman.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 275533846c96..d9e380d42749 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -54,7 +54,6 @@ let
     "openldap"
     "openvpn"
     "pihole"
-    "podman"
     "postfix"
     "postgres"
     "process"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix b/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
deleted file mode 100644
index 1a1c55c65180..000000000000
--- a/nixos/modules/services/monitoring/prometheus/exporters/podman.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ config, lib, pkgs, options }:
-
-with lib;
-
-let
-  cfg = config.services.prometheus.exporters.podman;
-in
-{
-  port = 9882;
-  serviceOpts = {
-    serviceConfig = {
-      ExecStart = ''
-        ${pkgs.prometheus-podman-exporter}/bin/prometheus-podman-exporter \
-          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
-          ${concatStringsSep " \\\n  " cfg.extraFlags}
-      '';
-    };
-  };
-}
