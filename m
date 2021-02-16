From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] nixos/sourcehut: adopt StateDirectory
Date: Tue, 16 Feb 2021 00:38:32 +0000
Message-ID: <113244.patch.a2b5a4697d6d@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/a2b5a4697d6d2a024c74e0fca6b7eed7d109f40d
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sourcehut/default.nix | 7 +++++--
 nixos/modules/services/misc/sourcehut/service.nix | 5 ++++-
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index 49c258587b13..9630537b3e79 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -95,9 +95,12 @@ in
 
     statePath = mkOption {
       type = types.path;
-      default = "/var/sourcehut";
+      default = "/var/lib/sourcehut";
       description = ''
-        Root state path for the sourcehut network.
+        Root state path for the sourcehut network. If left as the default value
+        this directory will automatically be created before the MPD server
+        starts, otherwise the sysadmin is responsible for ensuring the
+        directory exists with appropriate ownership and permissions.
       '';
     };
 
diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
index c1f18a6b8e9f..65b4ad020f9a 100644
--- a/nixos/modules/services/misc/sourcehut/service.nix
+++ b/nixos/modules/services/misc/sourcehut/service.nix
@@ -22,7 +22,10 @@ with serviceCfg; with lib; recursiveUpdate
     Group = user;
     Restart = "always";
     WorkingDirectory = statePath;
-  };
+  } // (if (cfg.statePath == "/var/lib/sourcehut/${serviceDrv.pname}") then {
+          StateDirectory = [ "sourcehut/${serviceDrv.pname}" ];
+        } else {})
+  ;
 
   preStart = ''
     if ! test -e ${statePath}/db; then
