From: "Gabriella Gonzalez" <gabriel@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Prevent `self-deploy` infinite reboot loop
Date: Mon, 04 Apr 2022 21:35:11 +0000
Message-ID: <167240.patch.0672e93a12ee@nixpkgs.nixlore.dev>
In-Reply-To: <167240@nixpkgs.nixlore.dev>
References: <167240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167240/commits/0672e93a12ee853531a08e5392d1529f56ed20d6
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the `self-deploy` service to not `reboot` if the
current system matches the target system.  This is necessary
because the `self-deploy` service will run again on system startup
---
 nixos/modules/services/system/self-deploy.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index d7130a13c731..2fe47026013c 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -152,10 +152,10 @@ in
 
         ${gitWithRepo} checkout FETCH_HEAD
 
-        nix-build${renderNixArgs cfg.nixArgs} ${lib.cli.toGNUCommandLineShell { } {
+        SYSTEM="$(nix-build${renderNixArgs cfg.nixArgs} ${lib.cli.toGNUCommandLineShell { } {
           attr = cfg.nixAttribute;
           out-link = outPath;
-        }} ${lib.escapeShellArg "${repositoryDirectory}${cfg.nixFile}"}
+        }} ${lib.escapeShellArg "${repositoryDirectory}${cfg.nixFile}"})"
 
         ${lib.optionalString (cfg.switchCommand != "test")
           "nix-env --profile /nix/var/nix/profiles/system --set ${outPath}"}
@@ -166,7 +166,13 @@ in
 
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
