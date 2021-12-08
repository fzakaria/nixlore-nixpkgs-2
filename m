From: "matthiasdv" <devriendt.matthias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add upstream jellyfin unit
Date: Wed, 08 Dec 2021 21:06:48 +0000
Message-ID: <149715.patch.96aa376ac409@nixpkgs.nixlore.dev>
In-Reply-To: <149715@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715/commits/96aa376ac4099e34943dbd974c3e870f9c6ad450
X-GitHub-Login: matthiasdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/jellyfin.nix | 42 ++----------------------
 pkgs/servers/jellyfin/default.nix        |  8 +++++
 2 files changed, 11 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index b9d54f27edc2..b4e457613f0f 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -44,6 +44,9 @@ in
   };
 
   config = mkIf cfg.enable {
+
+    systemd.packages = [ cfg.package ]; # will this get merged at systemd level?
+
     systemd.services.jellyfin = {
       description = "Jellyfin Media Server";
       after = [ "network.target" ];
@@ -55,45 +58,6 @@ in
         StateDirectory = "jellyfin";
         CacheDirectory = "jellyfin";
         ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";
-        Restart = "on-failure";
-
-        # Security options:
-
-        NoNewPrivileges = true;
-
-        AmbientCapabilities = "";
-        CapabilityBoundingSet = "";
-
-        # ProtectClock= adds DeviceAllow=char-rtc r
-        DeviceAllow = "";
-
-        LockPersonality = true;
-
-        PrivateTmp = true;
-        PrivateDevices = true;
-        PrivateUsers = true;
-
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-
-        RemoveIPC = true;
-
-        RestrictNamespaces = true;
-        # AF_NETLINK needed because Jellyfin monitors the network connection
-        RestrictAddressFamilies = [ "AF_NETLINK" "AF_INET" "AF_INET6" ];
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-
-        SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
-        SystemCallFilter = [
-          "@system-service"
-          "~@cpu-emulation" "~@debug" "~@keyring" "~@memlock" "~@obsolete" "~@privileged" "~@setuid"
-        ];
       };
     };
 
diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
index b9924c69e857..eeaefcecee20 100644
--- a/pkgs/servers/jellyfin/default.nix
+++ b/pkgs/servers/jellyfin/default.nix
@@ -109,6 +109,14 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  # what about /etc/default/jellyfin here?
+  postInstall = ''
+    mkdir -p $out/lib/systemd/system
+
+    substitute debian/jellyfin.service $out/lib/systemd/system/jellyfin.service \
+      --replace "/usr/bin/jellyfin" "$out/bin/jellyfin"
+  '';
+
   passthru.tests = {
     smoke-test = nixosTests.jellyfin;
   };
