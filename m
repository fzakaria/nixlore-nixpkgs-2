From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "apparmor: add apparmor_parser config file"
Date: Sun, 19 Jul 2020 03:58:20 +0000
Message-ID: <93457.patch.539ae5c93299@nixpkgs.nixlore.dev>
In-Reply-To: <93457@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457/commits/539ae5c93299cadc0664cfff2ffc69a9386caf6d
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2259fbdf4b703ca823ff390f63a39d6b80163e56.
---
 nixos/modules/security/apparmor.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
index 2ee10454fd26..cfc65b347bc6 100644
--- a/nixos/modules/security/apparmor.nix
+++ b/nixos/modules/security/apparmor.nix
@@ -23,17 +23,11 @@ in
          default = [];
          description = "List of packages to be added to apparmor's include path";
        };
-       parserConfig = mkOption {
-         type = types.str;
-         default = "";
-         description = "AppArmor parser configuration file content";
-       };
      };
    };
 
    config = mkIf cfg.enable {
      environment.systemPackages = [ pkgs.apparmor-utils ];
-     environment.etc."apparmor/parser.conf".text = cfg.parserConfig;
 
      boot.kernelParams = [ "apparmor=1" "security=apparmor" ];
 
