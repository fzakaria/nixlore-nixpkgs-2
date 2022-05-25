From: "Klemens Nanni" <klemens@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nix-gc: Escape user input
Date: Wed, 25 May 2022 03:31:26 +0000
Message-ID: <174389.patch.6eb8ac5e783c@nixpkgs.nixlore.dev>
In-Reply-To: <174389@nixpkgs.nixlore.dev>
References: <174389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174389/commits/6eb8ac5e783ccb21de82c6b1f7056cfedb4703c5
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-collect-garbage(1) has trivial flags so I see no danger here (yet),
but this is another example of service arguments exposed to users that
should be always be handled correctly.
---
 nixos/modules/services/misc/nix-gc.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index 293f4b5adfed..f7fe8a8302ea 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -1,4 +1,4 @@
-{ config, lib, ... }:
+{ config, lib, utils, ... }:
 
 with lib;
 
@@ -90,7 +90,9 @@ in
 
     systemd.services.nix-gc = lib.mkIf config.nix.enable {
       description = "Nix Garbage Collector";
-      serviceConfig.ExecStart = "${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
+      serviceConfig.ExecStart = utils.escapeSystemdExecArgs [
+        "${config.nix.package.out}/bin/nix-collect-garbage"
+      ] ++ cfg.options;
       startAt = optional cfg.automatic cfg.dates;
     };
 
