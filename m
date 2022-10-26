From: "Rafal Proszowski" <paroxp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sonarr: add package option
Date: Wed, 26 Oct 2022 09:38:06 +0000
Message-ID: <197872.patch.430970db4b63@nixpkgs.nixlore.dev>
In-Reply-To: <197872@nixpkgs.nixlore.dev>
References: <197872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197872/commits/430970db4b63844ed3f3505788a14d2469f1577e
X-GitHub-Login: paroxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment when Sonarr service is enabled on the system, we get the
default package available for that system version. This commit
introduces an option to override the package, giving the ability to
pinpoint to a specific version of the software.
---
 nixos/modules/services/misc/sonarr.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
index 5a5c9b5aaad8..3e2a72c5d592 100644
--- a/nixos/modules/services/misc/sonarr.nix
+++ b/nixos/modules/services/misc/sonarr.nix
@@ -35,6 +35,15 @@ in
         default = "sonarr";
         description = lib.mdDoc "Group under which Sonaar runs.";
       };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.sonarr;
+        defaultText = literalExpression "pkgs.sonarr";
+        description = ''
+          Sonarr package to use.
+        '';
+      };
     };
   };
 
@@ -52,7 +61,7 @@ in
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${pkgs.sonarr}/bin/NzbDrone -nobrowser -data='${cfg.dataDir}'";
+        ExecStart = "${cfg.package}/bin/NzbDrone -nobrowser -data='${cfg.dataDir}'";
         Restart = "on-failure";
       };
     };
