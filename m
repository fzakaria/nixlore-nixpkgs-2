From: "marius david" <mariusdavid@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.prometheus.exporters.systemd: correctly use extraFlags
Date: Wed, 09 Mar 2022 14:53:09 +0000
Message-ID: <163459.patch.3dbe8f841c23@nixpkgs.nixlore.dev>
In-Reply-To: <163459@nixpkgs.nixlore.dev>
References: <163459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163459/commits/3dbe8f841c238292a8b4cee078030be1da2fafd4
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/systemd.nix       | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/systemd.nix b/nixos/modules/services/monitoring/prometheus/exporters/systemd.nix
index c0a50f07d717..e030f194ab18 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/systemd.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/systemd.nix
@@ -11,7 +11,8 @@ in {
     serviceConfig = {
       ExecStart = ''
         ${pkgs.prometheus-systemd-exporter}/bin/systemd_exporter \
-          --web.listen-address ${cfg.listenAddress}:${toString cfg.port}
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+          ${concatStringsSep " " cfg.extraFlags}
       '';
       RestrictAddressFamilies = [
         # Need AF_UNIX to collect data
