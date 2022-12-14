From: "Gabriella Gonzalez" <gabriel@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Prevent `self-deploy` infinite reboot loop
Date: Wed, 14 Dec 2022 16:27:37 +0000
Message-ID: <206096.patch.02509092bccb@nixpkgs.nixlore.dev>
In-Reply-To: <206096@nixpkgs.nixlore.dev>
References: <206096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206096/commits/02509092bccbc59c91aac3ec0efe488ebf923f3b
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the `self-deploy` service to not `reboot` if the
current system matches the target system.  This is necessary
because the `self-deploy` service will run again on system startup
---
 nixos/modules/services/system/self-deploy.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index 9b1ebfd37522..b3242112ee55 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -150,14 +150,14 @@ in
           git init ${repositoryDirectory}
         fi
 
-        ${gitWithRepo} fetch ${lib.escapeShellArg cfg.repository} ${lib.escapeShellArg cfg.branch}
+        ${gitWithRepo} fetch ${cfg.repository} ${lib.escapeShellArg cfg.branch}
 
         ${gitWithRepo} checkout FETCH_HEAD
 
-        nix-build${renderNixArgs cfg.nixArgs} ${lib.cli.toGNUCommandLineShell { } {
+        SYSTEM="$(nix-build${renderNixArgs cfg.nixArgs} ${lib.cli.toGNUCommandLineShell { } {
           attr = cfg.nixAttribute;
           out-link = outPath;
-        }} ${lib.escapeShellArg "${repositoryDirectory}${cfg.nixFile}"}
+        }} ${lib.escapeShellArg "${repositoryDirectory}${cfg.nixFile}"})"
 
         ${lib.optionalString (cfg.switchCommand != "test")
           "nix-env --profile /nix/var/nix/profiles/system --set ${outPath}"}
@@ -168,7 +168,13 @@ in
 
         ${gitWithRepo} gc --prune=all
 
-        ${lib.optionalString (cfg.switchCommand == "boot") "systemctl reboot"}
+        ${lib.optionalString (cfg.switchCommand == "boot")
+          ''
+          if [ "$(readlink /run/current-system)" != "$SYSTEM" ]; then
+              systemctl reboot
+          fi
+          ''
+        }
       '';
     };
   };
