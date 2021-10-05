From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/79] nixos/containers-next: make start timeout configurable
Date: Tue, 05 Oct 2021 19:47:40 +0000
Message-ID: <140669.patch.60f41e6a7a34@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/60f41e6a7a346bfa26b5e278fe7fc2262eea57ac
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/containers-next/default.nix      | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 8729315123a9..63245c326beb 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -220,6 +220,15 @@ in {
             '';
           };
 
+          timeoutStartSec = mkOption {
+            type = types.str;
+            default = "90s";
+            description = ''
+              Timeout for the startup of the container. Corresponds to `DefaultTimeoutStartSec`
+              of {manpage}`systemd.system(5)`.
+            '';
+          };
+
           ephemeral = mkEnableOption "ephemeral container" // {
             description = lib.mdDoc ''
               `ephemeral` means that the container's rootfs will be wiped
@@ -436,7 +445,7 @@ in {
 
       nspawn = mapAttrs (const mkContainer) images;
       targets.machines.wants = map (x: "systemd-nspawn@${x}.service") (attrNames cfg);
-      services = flip mapAttrs' cfg (container: { activation, credentials, ... }:
+      services = flip mapAttrs' cfg (container: { activation, timeoutStartSec, credentials, ... }:
         nameValuePair "systemd-nspawn@${container}" {
           preStart = mkBefore ''
             if [ ! -d /var/lib/machines/${container} ]; then
@@ -449,7 +458,7 @@ in {
           before = [ "machines.target" ];
 
           serviceConfig = mkMerge [
-            {
+            { TimeoutStartSec = timeoutStartSec;
               # Inherit settings from `systemd-nspawn@.service`.
               # Workaround since settings from `systemd-nspawn@.service`-settings are not
               # picked up if an override exists and `systemd-nspawn@ldap` exists.
