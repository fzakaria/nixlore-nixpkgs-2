From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: define tailscaled.service in nixos module
Date: Wed, 19 Apr 2023 21:17:38 +0000
Message-ID: <227140.patch.1434f73dea78@nixpkgs.nixlore.dev>
In-Reply-To: <227140@nixpkgs.nixlore.dev>
References: <227140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227140/commits/1434f73dea78f4cc27f1f5413c29c08f44fb401e
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/tailscale.nix | 41 +++++++++++++++----
 pkgs/servers/tailscale/default.nix            |  3 --
 2 files changed, 34 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index c81cf293ab6d..dea7c00b7206 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -49,24 +49,51 @@ in {
         When set to `server` or `both`, IP forwarding will be enabled.
       '';
     };
+
+    extraFlags = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = [ "--no-logs-no-support" ];
+      description = lib.mdDoc "Extra command line arguments passed to tailscaled";
+    };
   };
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ]; # for the CLI
     systemd.packages = [ cfg.package ];
     systemd.services.tailscaled = {
-      wantedBy = [ "multi-user.target" ];
+      description = "Tailscale node agent";
+      documentation = [ "https://tailscale.com/kb/" ];
+      wants = [ "network-pre.target" ];
+      after = [ "network-pre.target" "NetworkManager.service" "systemd-resolved.service" ];
+
       path = [
         config.networking.resolvconf.package # for configuring DNS in some configs
         pkgs.procps     # for collecting running services (opt-in feature)
         pkgs.glibc      # for `getent` to look up user shells
       ];
-      serviceConfig.Environment = [
-        "PORT=${toString cfg.port}"
-        ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName}"''
-      ] ++ (lib.optionals (cfg.permitCertUid != null) [
-        "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
-      ]);
+
+      environment = lib.optionalAttrs (cfg.permitCertUid != null) {
+       TS_PERMIT_CERT_UID = cfg.permitCertUid;
+      };
+
+      serviceConfig = {
+        ExecStartPre = "${cfg.package}/bin/tailscaled --cleanup ${toString cfg.extraFlags}";
+        ExecStart = "${cfg.package}/bin/tailscaled --state=/var/lib/tailscale/tailscaled.state --socket=/run/tailscale/tailscaled.sock --port=${toString cfg.port} --tun=${lib.escapeShellArg cfg.interfaceName} ${toString cfg.extraFlags}";
+        ExecStopPost = "${cfg.package}/bin/tailscaled --cleanup ${toString cfg.extraFlags}";
+
+        Restart = "on-failure";
+        RuntimeDirectory = "tailscale";
+        RuntimeDirectoryMode = "0755";
+        StateDirectory = "tailscale";
+        StateDirectoryMode = "0700";
+        CacheDirectory = "tailscale";
+        CacheDirectoryMode = "0750";
+        Type = "notify";
+      };
+
+      wantedBy = [ "multi-user.target" ];
+
       # Restart tailscaled with a single `systemctl restart` at the
       # end of activation, rather than a `stop` followed by a later
       # `start`. Activation over Tailscale can hang for tens of
diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 94893b5465e1..d544140d7e64 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -30,9 +30,6 @@ buildGoModule rec {
   postInstall = lib.optionalString stdenv.isLinux ''
     wrapProgram $out/bin/tailscaled --prefix PATH : ${lib.makeBinPath [ iproute2 iptables getent shadow ]}
     wrapProgram $out/bin/tailscale --suffix PATH : ${lib.makeBinPath [ procps ]}
-
-    sed -i -e "s#/usr/sbin#$out/bin#" -e "/^EnvironmentFile/d" ./cmd/tailscaled/tailscaled.service
-    install -D -m0444 -t $out/lib/systemd/system ./cmd/tailscaled/tailscaled.service
   '';
 
   meta = with lib; {
