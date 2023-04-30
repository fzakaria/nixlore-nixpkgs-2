From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] Remove with lib
Date: Sun, 30 Apr 2023 09:11:50 +0000
Message-ID: <229085.patch.9118df78533f@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/9118df78533f3216b3e3e50d9174bdfedc1c5e79
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index 170ccd6b32d4..3a0eaaec0df3 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -1,11 +1,11 @@
 { config, lib, pkgs, ... }:
 
-with lib;
 
 let
+  inherit (lib) mkIf mkMerge nameValuePair optionalString types mkOption mapAttrs';
   nixCommand =
     "${pkgs.nix}/bin/nix --extra-experimental-features 'nix-command flakes'";
-  mkBuilds = attrs: concatMapStrings mkBuild attrs;
+  mkBuilds = attrs: lib.concatMapStrings mkBuild attrs;
   mkBuild = attr:
     if builtins.typeOf attr == "string" then ''
       if ! ${nixCommand} build .#${attr};
@@ -78,7 +78,7 @@ let
           cd repo || exit
           ${pkgs.git}/bin/git fetch
         fi
-        ${lib.optionalString (cfg.gitCryptKeyFile != null) ''
+        ${optionalString (cfg.gitCryptKeyFile != null) ''
           ${pkgs.git-crypt}/bin/git-crypt unlock ${cfg.gitCryptKeyFile}
         ''}
         rm -f ./*.log
@@ -90,12 +90,12 @@ let
           ${pkgs.git}/bin/git checkout -b ${cfg.updateBranch}
         fi
         ${pkgs.git}/bin/git merge origin/${cfg.mainBranch} || true
-        ${lib.optionalString cfg.updateFlake ''
+        ${optionalString cfg.updateFlake ''
           ${nixCommand} flake update --commit-lock-file
         ''}
         ${cfg.updateScript}
         ${mkBuilds cfg.buildAttributes}
-        ${lib.optionalString cfg.failLogInCommitMsg ''
+        ${optionalString cfg.failLogInCommitMsg ''
           oldmessage=$(${pkgs.git}/bin/git log -n1 --pretty=%B)
           faillog=$(cat fail.log | ${pkgs.gawk}/bin/awk '{print $0 " failed"}')
           ${pkgs.git}/bin/git commit --amend -m "$(echo $oldmessage; printf "\n\n"; echo $faillog)"
