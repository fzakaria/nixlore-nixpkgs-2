From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nix-daemon: restart on failure
Date: Tue, 09 Nov 2021 20:31:00 +0000
Message-ID: <145246.patch.76c8d322cf5e@nixpkgs.nixlore.dev>
In-Reply-To: <145246@nixpkgs.nixlore.dev>
References: <145246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145246/commits/76c8d322cf5ea150f89d6f0f0a11fb7b8a563d9c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index d04937004777..ff28bdb3ecc2 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -586,11 +586,12 @@ in
 
         unitConfig.RequiresMountsFor = "/nix/store";
 
-        serviceConfig =
-          { Nice = cfg.daemonNiceLevel;
-            IOSchedulingPriority = cfg.daemonIONiceLevel;
-            LimitNOFILE = 4096;
-          };
+        serviceConfig = {
+          Nice = cfg.daemonNiceLevel;
+          IOSchedulingPriority = cfg.daemonIONiceLevel;
+          LimitNOFILE = 4096;
+          Restart = "on-failure";
+        };
 
         restartTriggers = [ nixConf ];
       };
