From: "Edgar B" <39066502+Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: add client options
Date: Thu, 29 Jun 2023 11:40:27 +0000
Message-ID: <240522.patch.5a1e03975b75@nixpkgs.nixlore.dev>
In-Reply-To: <240522@nixpkgs.nixlore.dev>
References: <240522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240522/commits/5a1e03975b758d949da3e40e81b30ea4b743dd83
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/tailscale.nix | 201 ++++++++++++++----
 1 file changed, 156 insertions(+), 45 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 384c86bd879e..0d4e9cc96a6c 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -5,7 +5,8 @@ with lib;
 let
   cfg = config.services.tailscale;
   isNetworkd = config.networking.useNetworkd;
-in {
+in
+{
   meta.maintainers = with maintainers; [ danderson mbaillie twitchyliquid64 ];
 
   options.services.tailscale = {
@@ -49,56 +50,166 @@ in {
         When set to `server` or `both`, IP forwarding will be enabled.
       '';
     };
-  };
 
-  config = mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ]; # for the CLI
-    systemd.packages = [ cfg.package ];
-    systemd.services.tailscaled = {
-      wantedBy = [ "multi-user.target" ];
-      path = [
-        config.networking.resolvconf.package # for configuring DNS in some configs
-        pkgs.procps     # for collecting running services (opt-in feature)
-        pkgs.glibc      # for `getent` to look up user shells
-        pkgs.kmod       # required to pass tailscale's v6nat check
-      ];
-      serviceConfig.Environment = [
-        "PORT=${toString cfg.port}"
-        ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName}"''
-      ] ++ (lib.optionals (cfg.permitCertUid != null) [
-        "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
-      ]);
-      # Restart tailscaled with a single `systemctl restart` at the
-      # end of activation, rather than a `stop` followed by a later
-      # `start`. Activation over Tailscale can hang for tens of
-      # seconds in the stop+start setup, if the activation script has
-      # a significant delay between the stop and start phases
-      # (e.g. script blocked on another unit with a slow shutdown).
-      #
-      # Tailscale is aware of the correctness tradeoff involved, and
-      # already makes its upstream systemd unit robust against unit
-      # version mismatches on restart for compatibility with other
-      # linux distros.
-      stopIfChanged = false;
-    };
+    client = {
+      enable = mkEnableOption (lib.mdDoc "Enable Tailscale autoconnect");
 
-    boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {
-      "net.ipv4.conf.all.forwarding" = mkOverride 97 true;
-      "net.ipv6.conf.all.forwarding" = mkOverride 97 true;
-    };
+      authkeyFile = mkOption {
+        type = types.str;
+        description = lib.mdDoc "The authkey to use for authentication with Tailscale";
+        example = "/var/lib/secrets/tailscale/authkey";
+      };
+
+      loginServer = mkOption {
+        type = types.str;
+        default = "";
+        description = lib.mdDoc "The login server to use for authentication with Tailscale";
+        example = "https://login.tailscale.com";
+      };
 
-    networking.firewall.checkReversePath = mkIf (cfg.useRoutingFeatures == "client" || cfg.useRoutingFeatures == "both") "loose";
+      advertiseExitNode = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc "Whether to advertise this node as an exit node";
+      };
 
-    networking.dhcpcd.denyInterfaces = [ cfg.interfaceName ];
+      exitNode = mkOption {
+        type = types.str;
+        default = "";
+        description = lib.mdDoc "The exit node to use for this node";
+        example = "my-exit-node";
+      };
 
-    systemd.network.networks."50-tailscale" = mkIf isNetworkd {
-      matchConfig = {
-        Name = cfg.interfaceName;
+      exitNodeAllowLanAccess = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc "Whether to allow LAN access to this node";
       };
-      linkConfig = {
-        Unmanaged = true;
-        ActivationPolicy = "manual";
+
+      otherFlags = mkOption {
+        type = types.listOf types.str;
+        default = [""];
+        description = lib.mdDoc "Other flags to pass to `tailscale up`";
+        example = ["--shields-up" "--ssh"];
       };
     };
   };
-}
+
+  config =
+    let
+      daemon = lib.mkIf cfg.enable {
+        environment.systemPackages = [ cfg.package ]; # for the CLI
+        systemd.packages = [ cfg.package ];
+        systemd.services.tailscaled = {
+          wantedBy = [ "multi-user.target" ];
+          path = [
+            config.networking.resolvconf.package # for configuring DNS in some configs
+            pkgs.procps # for collecting running services (opt-in feature)
+            pkgs.glibc # for `getent` to look up user shells
+            pkgs.kmod # required to pass tailscale's v6nat check
+          ];
+          serviceConfig.Environment = [
+            "PORT=${toString cfg.port}"
+            ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName}"''
+          ] ++ (lib.optionals (cfg.permitCertUid != null) [
+            "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
+          ]);
+          # Restart tailscaled with a single `systemctl restart` at the
+          # end of activation, rather than a `stop` followed by a later
+          # `start`. Activation over Tailscale can hang for tens of
+          # seconds in the stop+start setup, if the activation script has
+          # a significant delay between the stop and start phases
+          # (e.g. script blocked on another unit with a slow shutdown).
+          #
+          # Tailscale is aware of the correctness tradeoff involved, and
+          # already makes its upstream systemd unit robust against unit
+          # version mismatches on restart for compatibility with other
+          # linux distros.
+          stopIfChanged = false;
+        };
+
+        boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {
+          "net.ipv4.conf.all.forwarding" = mkOverride 97 true;
+          "net.ipv6.conf.all.forwarding" = mkOverride 97 true;
+        };
+
+        networking.firewall.checkReversePath = mkIf (cfg.useRoutingFeatures == "client" || cfg.useRoutingFeatures == "both") "loose";
+
+        networking.dhcpcd.denyInterfaces = [ cfg.interfaceName ];
+
+        systemd.network.networks."50-tailscale" = mkIf isNetworkd {
+          matchConfig = {
+            Name = cfg.interfaceName;
+          };
+          linkConfig = {
+            Unmanaged = true;
+            ActivationPolicy = "manual";
+          };
+        };
+      };
+
+      client = lib.mkIf cfg.client.enable {
+        assertions = [
+          {
+            assertion = cfg.client.enable -> cfg.enable;
+            message = "client.enable must be false if enable is false";
+          }
+          {
+            assertion = cfg.client.authkeyFile != "";
+            message = "authkeyFile must be set";
+          }
+          {
+            assertion = cfg.client.exitNodeAllowLanAccess -> cfg.client.exitNode != "";
+            message = "exitNodeAllowLanAccess must be false if exitNode is not set";
+          }
+          {
+            assertion = cfg.client.advertiseExitNode -> cfg.client.exitNode == "";
+            message = "advertiseExitNode must be false if exitNode is set";
+          }
+          {
+            assertion = cfg.client.advertiseExitNode -> cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both";
+            message = "advertiseExitNode must be false if useRoutingFeatures is not server or both";
+          }
+        ];
+
+        systemd.services.tailscale-autoconnect = {
+          description = "Automatic connection to Tailscale";
+
+          # make sure tailscale is running before trying to connect to tailscale
+          after = [ "network-pre.target" "tailscale.service" ];
+          wants = [ "network-pre.target" "tailscale.service" ];
+          wantedBy = [ "multi-user.target" ];
+
+          serviceConfig.Type = "oneshot";
+
+          script = with pkgs; ''
+            # wait for tailscaled to settle
+            sleep 2
+
+            # check if we are already authenticated to tailscale
+            status="$(${tailscale}/bin/tailscale status -json | ${jq}/bin/jq -r .BackendState)"
+            echo "tailscale status: $status"
+            if [ "$status" != "NeedsLogin" ]; then
+                exit 0
+            fi
+
+            # otherwise authenticate with tailscale
+            # timeout after 10 seconds to avoid hanging the boot process
+            ${coreutils}/bin/timeout 10 ${tailscale}/bin/tailscale up \
+              ${lib.optionalString (cfg.client.loginServer != "") "--login-server=${cfg.client.loginServer}"} \
+              --authkey=$(cat "${cfg.client.authkeyFile}")
+
+            # we have to proceed in two steps because some options are only available
+            # after authentication
+            ${coreutils}/bin/timeout 10 ${tailscale}/bin/tailscale up \
+              ${lib.optionalString (cfg.client.loginServer != "") "--login-server=${cfg.client.loginServer}"} \
+              ${lib.optionalString (cfg.client.advertiseExitNode) "--advertise-exit-node"} \
+              ${lib.optionalString (cfg.client.exitNode != "") "--exit-node=${cfg.client.exitNode}"} \
+              ${lib.optionalString (cfg.client.exitNodeAllowLanAccess) "--exit-node-allow-lan-access"} \
+              ${escapeShellArgs cfg.client.otherFlags}
+          '';
+        };
+      };
+    in
+      lib.mkMerge [ daemon client ];
+    }
