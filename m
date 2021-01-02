From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: fix hardware acceleration
Date: Sat, 02 Jan 2021 14:41:58 +0000
Message-ID: <108224.patch.0f52d71fa8bf@nixpkgs.nixlore.dev>
In-Reply-To: <108224@nixpkgs.nixlore.dev>
References: <108224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108224/commits/0f52d71fa8bfbc907bd508c575f07d7a0e16a5a2
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

issue mentioned in #98176
---
 nixos/modules/services/misc/jellyfin.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 6a47dc3628f4..30e9ee013db2 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -41,6 +41,8 @@ in
       serviceConfig = rec {
         User = cfg.user;
         Group = cfg.group;
+        # Allows access to drm devices for transcoding with hardware acceleration
+        SupplementaryGroups = [ "video" ];
         StateDirectory = "jellyfin";
         CacheDirectory = "jellyfin";
         ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";
@@ -54,12 +56,12 @@ in
         CapabilityBoundingSet = "";
 
         # ProtectClock= adds DeviceAllow=char-rtc r
-        DeviceAllow = "";
+        # char-drm Allows ffmpeg to transcode with hardware acceleration
+        DeviceAllow = [ "char-drm rw" ];
 
         LockPersonality = true;
 
         PrivateTmp = true;
-        PrivateDevices = true;
         PrivateUsers = true;
 
         ProtectClock = true;
