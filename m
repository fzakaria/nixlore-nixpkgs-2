From: "Anillc" <i@anillc.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireguard: add reload support
Date: Sat, 18 Dec 2021 13:59:18 +0000
Message-ID: <151192.patch.031a6401a64c@nixpkgs.nixlore.dev>
In-Reply-To: <151192@nixpkgs.nixlore.dev>
References: <151192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151192/commits/031a6401a64c1f39e19200d6a062f73d6d2dfc32
X-GitHub-Login: Anillc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/wireguard.nix | 39 ++++++++++++++-----
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
index 7cd44b2f8a0a..5c7b93f7445c 100644
--- a/nixos/modules/services/networking/wireguard.nix
+++ b/nixos/modules/services/networking/wireguard.nix
@@ -375,6 +375,16 @@ let
         wg = nsWrap "wg" src dst;
         ns = if dst == "init" then "1" else dst;
 
+        wg_setup = ''
+          ${concatMapStringsSep "\n" (ip:
+            ''${ipPostMove} address add "${ip}" dev "${name}"''
+          ) values.ips}
+          ${concatStringsSep " " (
+            [ ''${wg} set "${name}" private-key "${privKey}"'' ]
+            ++ optional (values.listenPort != null) ''listen-port "${toString values.listenPort}"''
+          )}
+        '';
+
     in
     nameValuePair "wireguard-${name}"
       {
@@ -382,6 +392,7 @@ let
         requires = [ "network-online.target" ];
         after = [ "network.target" "network-online.target" ];
         wantedBy = [ "multi-user.target" ];
+        reloadIfChanged = true;
         environment.DEVICE = name;
         path = with pkgs; [ kmod iproute2 wireguard-tools ];
 
@@ -398,20 +409,26 @@ let
           ${ipPreMove} link add dev "${name}" type wireguard
           ${optionalString (values.interfaceNamespace != null && values.interfaceNamespace != values.socketNamespace) ''${ipPreMove} link set "${name}" netns "${ns}"''}
 
-          ${concatMapStringsSep "\n" (ip:
-            ''${ipPostMove} address add "${ip}" dev "${name}"''
-          ) values.ips}
-
-          ${concatStringsSep " " (
-            [ ''${wg} set "${name}" private-key "${privKey}"'' ]
-            ++ optional (values.listenPort != null) ''listen-port "${toString values.listenPort}"''
-          )}
+          ${wg_setup}
 
           ${ipPostMove} link set up dev "${name}"
 
           ${values.postSetup}
         '';
 
+        # Accroding to the man page, seting the `listen-port` to `0` will be chosen randomly (that's the default behavior).
+        # The `fwmask` never used in this module, so we could ignore it.
+        # And the `private-key` will be set at the `wg_setup`.
+        # The rest arguments are for setting the peers. They are managed by the peer units.
+        # Because the peer units won't delete the interface, we needn't write reload script. Restart has the effect of reloading.
+        reload = ''
+          ${wg} set ${name} listen-port 0
+          ${concatMapStringsSep "\n" (ip:
+            ''${ipPostMove} address del "${ip}" dev "${name}"''
+          ) values.ips}
+          ${wg_setup}
+        '';
+
         postStop = ''
           ${ipPostMove} link del dev "${name}"
           ${values.postShutdown}
@@ -444,7 +461,11 @@ in
       };
 
       interfaces = mkOption {
-        description = "WireGuard interfaces.";
+        description = ''
+          WireGuard interfaces.
+          If you had some security update, you can restart (<code>systemctl restart wireguard-$NAME</code>)
+          the service to ensure the patches are applied.
+        '';
         default = {};
         example = {
           wg0 = {
