From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chrony: systemd service hardening
Date: Wed, 25 Nov 2020 22:27:25 +0000
Message-ID: <104944.patch.cafb08f6792e@nixpkgs.nixlore.dev>
In-Reply-To: <104944@nixpkgs.nixlore.dev>
References: <104944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104944/commits/cafb08f6792ed46d1f3de58fe5d4138860b7063d
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service can successfully work with more systemd sandboxing
in place. Changing `ProtectSystem` from `full` to `strict` makes
the entire filesystem read-only, with the exception of two
directories listed under `ReadWritePaths`. Many other sandbox
options added as well, unfortunately I couldn't source them
from the project itself as they only provide a very basic
systemd service template.

The `/var/run/chrony` path is compiled in the `chronyd` binary,
as well as in the `chronyc` client.
---
 .../services/networking/ntp/chrony.nix        | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index e6fa48daf46c..6047be210d23 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -5,6 +5,7 @@ with lib;
 let
   cfg = config.services.chrony;
 
+  runDir = "/var/run/chrony";
   stateDir = "/var/lib/chrony";
   driftFile = "${stateDir}/chrony.drift";
   keyFile = "${stateDir}/chrony.keys";
@@ -116,9 +117,34 @@ in
           { Type = "simple";
             ExecStart = "${pkgs.chrony}/bin/chronyd ${chronyFlags}";
 
-            ProtectHome = "yes";
-            ProtectSystem = "full";
+            KeyringMode = "private";
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            NoNewPrivileges = true;
+            PrivateMounts = "yes";
             PrivateTmp = "yes";
+            ProtectControlGroups = true;
+            ProtectHome = "yes";
+            ProtectHostname = true;
+            ProtectKernelModules = true;
+            ProtectKernelTunables = true;
+            ProtectSystem = "strict";
+            ReadWritePaths = [ runDir stateDir ];
+            RemoveIPC = true;
+            RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
+            RestrictNamespaces = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            SystemCallFilter = "@system-service @clock";
+            SystemCallArchitectures = "native";
+
+            # even though in the default configuration chrony does not access the rtc clock,
+            # it may be configured to so so either with the 'rtcfile' configuration option
+            # or using the '-s' flag. so we make sure rtc devices can still be used by it.
+            # at the same time there is no need for chrony to access any other device types.
+            DeviceAllow = "char-rtc";
+            DevicePolicy = "closed";
+
           };
 
       };
