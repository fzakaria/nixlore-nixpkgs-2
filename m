From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/sane: make listen addresses of `saned` configurable
Date: Fri, 09 Jun 2023 15:56:52 +0000
Message-ID: <236869.patch.2f7a970c1281@nixpkgs.nixlore.dev>
In-Reply-To: <236869@nixpkgs.nixlore.dev>
References: <236869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236869/commits/2f7a970c128177959892b556bc3b7718a46102ed
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/sane.nix | 30 +++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index 324200e365cb..4c2a6d6a22bd 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -37,6 +37,8 @@ let
 
   enabled = config.hardware.sane.enable || config.services.saned.enable;
 
+  listenStreams = map (address: "${address}:${toString config.services.saned.listenPort}") config.services.saned.listenAddresses;
+
 in
 
 {
@@ -165,6 +167,32 @@ in
       '';
     };
 
+    services.saned.listenAddresses = mkOption {
+      type = types.listOf types.string;
+      default = [ "0.0.0.0" "[::]" ];
+      example = [ "192.168.25.3" "[2041:0000:140f::875b:131b]" ];
+      description = lib.mdDoc ''
+        The IPv4/IPv6 address(es) on which `saned` binds to and listens for incoming requests.
+      '';
+    };
+
+    # it's a deliberate decision to make `listenPort` read-only,
+    # since the `sane-net` backend doesn't allow to define a custom port per remote scanner,
+    # but instead relies on `sane-port` from `/etc/services`, which would then have to be the
+    # same port for all remote devices.
+    # Besides that, `/etc/services` isn't easily customizable on NixOS, but is instead taken
+    # as-is from pkgs.iana-etc
+    services.saned.listenPort = mkOption {
+      type = types.port;
+      default = 6566;
+      example = literalExpression "7654";
+      description = lib.mdDoc ''
+        Port on which `saned` listens for incoming requests.
+      '';
+      readOnly = true;
+      visible = false;
+    };
+
     services.saned.extraConfig = mkOption {
       type = types.lines;
       default = "";
@@ -211,7 +239,7 @@ in
       systemd.sockets.saned = {
         description = "saned incoming socket";
         wantedBy = [ "sockets.target" ];
-        listenStreams = [ "0.0.0.0:6566" "[::]:6566" ];
+        listenStreams = listenStreams;
         socketConfig = {
           # saned needs to distinguish between IPv4 and IPv6 to open matching data sockets.
           BindIPv6Only = "ipv6-only";
