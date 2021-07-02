From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-gc: remove unnecessary text derivation
Date: Fri, 02 Jul 2021 07:21:53 +0000
Message-ID: <128950.patch.ab77f08e4ec2@nixpkgs.nixlore.dev>
In-Reply-To: <128950@nixpkgs.nixlore.dev>
References: <128950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128950/commits/ab77f08e4ec23da951e53a19358e2e876523d292
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-gc.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index a7a6a3b59644..59df2ad30c1f 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -65,7 +65,7 @@ in
 
       options = mkOption {
         default = "";
-        example = "--max-freed $((64 * 1024**3))";
+        example = ''--max-freed ''${64 * 1024 * 1024 * 1024}'';
         type = types.str;
         description = ''
           Options given to <filename>nix-collect-garbage</filename> when the
@@ -84,7 +84,7 @@ in
 
     systemd.services.nix-gc = {
       description = "Nix Garbage Collector";
-      script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
+      serviceConfig.ExecStart = "${lib.getBin config.nix.package}/bin/nix-collect-garbage ${cfg.options}";
       startAt = optional cfg.automatic cfg.dates;
     };
 
