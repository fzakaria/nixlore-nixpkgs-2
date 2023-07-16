From: "Brendan Taylor" <bct@diffeq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gonic: allow access to audio devices when jukebox-enabled
Date: Sun, 16 Jul 2023 13:01:12 +0000
Message-ID: <243799.patch.078a79e8546c@nixpkgs.nixlore.dev>
In-Reply-To: <243799@nixpkgs.nixlore.dev>
References: <243799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243799/commits/078a79e8546c2250b3a03dde8b551d07d3380d3a
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/gonic.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
index 65cf10f2c4b4..7bc6fb26bc0e 100644
--- a/nixos/modules/services/audio/gonic.nix
+++ b/nixos/modules/services/audio/gonic.nix
@@ -41,7 +41,11 @@ in
       description = "Gonic Media Server";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
+      serviceConfig = let
+        jukeboxEnabled = if cfg.settings?jukebox-enabled
+        then lib.last cfg.settings.jukebox-enabled
+        else false;
+      in {
         ExecStart =
           let
             # these values are null by default but should not appear in the final config
@@ -64,9 +68,10 @@ in
         ++ lib.optional (cfg.settings.tls-cert != null) cfg.settings.tls-cert
         ++ lib.optional (cfg.settings.tls-key != null) cfg.settings.tls-key;
         CapabilityBoundingSet = "";
+        DeviceAllow = lib.optionalString jukeboxEnabled "char-alsa rw";
         RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
         RestrictNamespaces = true;
-        PrivateDevices = true;
+        PrivateDevices = !jukeboxEnabled;
         PrivateUsers = true;
         ProtectClock = true;
         ProtectControlGroups = true;
@@ -74,6 +79,7 @@ in
         ProtectKernelLogs = true;
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
+        SupplementaryGroups = lib.optionals jukeboxEnabled ["audio"];
         SystemCallArchitectures = "native";
         SystemCallFilter = [ "@system-service" "~@privileged" ];
         RestrictRealtime = true;
