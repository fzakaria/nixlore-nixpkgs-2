From: =?utf-8?q?G=C3=A9za_B=C3=BAza?= <bghome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jackett: add Systemd sandboxing configuration
Date: Mon, 16 Jan 2023 14:43:05 +0000
Message-ID: <211096.patch.b3c825d1eff8@nixpkgs.nixlore.dev>
In-Reply-To: <211096@nixpkgs.nixlore.dev>
References: <211096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211096/commits/b3c825d1eff82e1f9789d8ac620659f873956cf6
X-GitHub-Login: elvetemedve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply security sandboxing via Systemd service configuration:
- All unnecessary privileges are dropped.
- The only writable directories are /tmp and the home of the jackett user.
- Only can execute installed applications from the Nix store.
- Network access is not restricted as the setup can vary across users. So it should be configured in the firewall.
---
 nixos/modules/services/misc/jackett.nix | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
index b0edf0d18da4..897ca5a1d9ec 100644
--- a/nixos/modules/services/misc/jackett.nix
+++ b/nixos/modules/services/misc/jackett.nix
@@ -60,6 +60,55 @@ in
         Group = cfg.group;
         ExecStart = "${cfg.package}/bin/Jackett --NoUpdates --DataFolder '${cfg.dataDir}'";
         Restart = "on-failure";
+
+        # Sandboxing
+        CapabilityBoundingSet = [
+          "CAP_NET_BIND_SERVICE"
+        ];
+        ExecPaths = [
+          "${builtins.storeDir}"
+        ];
+        LockPersonality = true;
+        NoExecPaths = [
+          "/"
+        ];
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        ReadWritePaths = [
+          "${config.users.users.${cfg.user}.home}"
+        ];
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@clock"
+          "~@cpu-emulation"
+          "~@debug"
+          "~@obsolete"
+          "~@reboot"
+          "~@module"
+          "~@mount"
+          "~@swap"
+        ];
+        UMask = "0077";
       };
     };
 
