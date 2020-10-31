From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixos/fossil-server: add systemd hardening options
Date: Sat, 31 Oct 2020 11:39:02 +0000
Message-ID: <102221.patch.bb298b4921b2@nixpkgs.nixlore.dev>
In-Reply-To: <102221@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221/commits/bb298b4921b2b016785531b770b7343844ee3cf0
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/fossil-server.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
index 2e35cf0a0dc4..5073f4c4ce69 100644
--- a/nixos/modules/services/development/fossil-server.nix
+++ b/nixos/modules/services/development/fossil-server.nix
@@ -149,6 +149,16 @@ in
         + (optionalString cfg.repolist "--repolist ")
         + "--port ${toString cfg.port} "
         + cfg.repository;
+        PrivateTmp = "yes";
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE CAP_DAC_READ_SEARCH";
+        RestrictNamespaces = "uts ipc pid user cgroup";
+        ProtectKernelTunables = "yes";
+        ProtectKernelModules = "yes";
+        ProtectControlGroups = "yes";
+        PrivateDevices = "yes";
+        RestrictSUIDSGID = true;
       };
     };
 
