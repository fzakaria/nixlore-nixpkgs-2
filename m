From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/i2pd: add systemd service hardening
Date: Thu, 16 Feb 2023 14:18:39 +0000
Message-ID: <216642.patch.8c4713fdcfce@nixpkgs.nixlore.dev>
In-Reply-To: <216642@nixpkgs.nixlore.dev>
References: <216642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216642/commits/8c4713fdcfce24c282bc1c723f4376a5a9a77171
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index fc0f282bf9e7..ae5bd0e1ce84 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -788,6 +788,32 @@ in
         KillSignal = if cfg.gracefulShutdown then "SIGINT" else "SIGTERM";
         TimeoutStopSec = if cfg.gracefulShutdown then "10m" else "30s";
         SendSIGKILL = true;
+        ## Hardening
+        # Taken from https://github.com/archlinux/svntogit-community/blob/packages/i2pd/trunk/030-i2pd-systemd-service-hardening.patch
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateDevices = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        NoNewPrivileges = true;
+        MemoryDenyWriteExecute = true;
+        LockPersonality = true;
+        SystemCallFilter = "@system-service";
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        PrivateMounts = true;
+        PrivateUsers = true;
+        ReadWritePaths = homeDir;
+        RemoveIPC = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
       };
     };
   };
