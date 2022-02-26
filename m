From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/opentracker: add some process isolation flags
Date: Sat, 26 Feb 2022 18:13:14 +0000
Message-ID: <162013.patch.ecb0bb06530e@nixpkgs.nixlore.dev>
In-Reply-To: <162013@nixpkgs.nixlore.dev>
References: <162013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162013/commits/ecb0bb06530e463e1c1d4e19da01d38505a53c4b
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/opentracker.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
index 7d67491c1191..892874bdad79 100644
--- a/nixos/modules/services/torrent/opentracker.nix
+++ b/nixos/modules/services/torrent/opentracker.nix
@@ -38,6 +38,21 @@ in {
         PrivateTmp = true;
         WorkingDirectory = "/var/empty";
         # By default opentracker drops all privileges and runs in chroot after starting up as root.
+
+        CapabilityBoundingSet = "CAP_SYS_CHROOT CAP_SETUID CAP_SETGID";
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateDevices = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = "AF_INET AF_INET6";
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
       };
     };
   };
