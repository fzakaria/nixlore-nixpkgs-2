From: "Ruby Iris Juric" <ruby@srxl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/keyutils: init
Date: Thu, 06 Apr 2023 12:41:25 +0000
Message-ID: <224990.patch.2acd29a7e559@nixpkgs.nixlore.dev>
In-Reply-To: <224990@nixpkgs.nixlore.dev>
References: <224990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224990/commits/2acd29a7e559053b461b1ec561d7e20d8f7ae232
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also changed the NFS module to utilize the new module, so they don't conflict
writing to request-key.conf.
---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/programs/keyutils.nix     | 81 +++++++++++++++++++++++++
 nixos/modules/tasks/filesystems/nfs.nix | 15 +++--
 3 files changed, 91 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/programs/keyutils.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ed6e36eb5733..c2419e3965fa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -189,6 +189,7 @@
   ./programs/kbdlight.nix
   ./programs/kclock.nix
   ./programs/kdeconnect.nix
+  ./programs/keyutils.nix
   ./programs/less.nix
   ./programs/liboping.nix
   ./programs/light.nix
diff --git a/nixos/modules/programs/keyutils.nix b/nixos/modules/programs/keyutils.nix
new file mode 100644
index 000000000000..3b0e111c7df7
--- /dev/null
+++ b/nixos/modules/programs/keyutils.nix
@@ -0,0 +1,81 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.keyutils;
+
+  keyProgram = with lib;
+    types.submodule {
+      options = {
+        op = mkOption {
+          type = types.str;
+          example = "create";
+          description = mdDoc "The requested key operation to match.";
+        };
+        type = mkOption {
+          type = types.str;
+          default = "*";
+          example = "user";
+          description = mdDoc "The requested key type to match.";
+        };
+        description = mkOption {
+          type = types.str;
+          default = "*";
+          example = "debug:*";
+          description = mdDoc "The requested key description to match.";
+        };
+        calloutInfo = mkOption {
+          type = types.str;
+          default = "*";
+          example = "negate";
+          description = mdDoc "The requested key callout info to match.";
+        };
+        command = mkOption {
+          type = types.str;
+          example = literalExpression
+            ''"''${pkgs.keyutils}/bin/keyctl negate %k 30 %S"'';
+          description = mdDoc ''
+            The command to execute to generate the key.
+
+            See {manpage}`request-key.conf(5)` for information on available substitutions.
+          '';
+        };
+      };
+    };
+in {
+  options.programs.keyutils = with lib; {
+    enable = mkEnableOption (mdDoc
+      "configuration of userspace utilities for Linux keyring management");
+
+    package = mkPackageOptionMD pkgs "keyutils" { };
+
+    keyPrograms = mkOption {
+      type = types.listOf keyProgram;
+      default = [ ];
+      description = mdDoc ''
+        A list of attrsets describing what programs to use to instantiate keys.
+
+        See {manpage}`request-key.conf(5)`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc."request-key.conf".text = let
+      configLines = lib.concatStringsSep "\n" (builtins.map
+        (p: "${p.op} ${p.type} ${p.description} ${p.calloutInfo} ${p.command}")
+        cfg.keyPrograms);
+    in ''
+      create user         debug:loop:* *        |${pkgs.coreutils}/bin/cat
+      create user         debug:*      negate   ${cfg.package}/bin/keyctl negate %k 30 %S
+      create user         debug:*      rejected ${cfg.package}/bin/keyctl reject %k 30 %c %S
+      create user         debug:*      expired  ${cfg.package}/bin/keyctl reject %k 30 %c %S
+      create user         debug:*      revoked  ${cfg.package}/bin/keyctl reject %k 30 %c %S
+      create user         debug:*      *        ${cfg.package}/share/keyutils/request-key-debug.sh %k %d %c %S
+      create dns_resolver *            *        ${cfg.package}/bin/key.dns_resolver %k
+
+      ${configLines}
+    '';
+  };
+}
diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
index 8c631f0772db..508768038aee 100644
--- a/nixos/modules/tasks/filesystems/nfs.nix
+++ b/nixos/modules/tasks/filesystems/nfs.nix
@@ -14,9 +14,6 @@ let
 
   idmapdConfFile = format.generate "idmapd.conf" cfg.idmapd.settings;
   nfsConfFile = pkgs.writeText "nfs.conf" cfg.extraConfig;
-  requestKeyConfFile = pkgs.writeText "request-key.conf" ''
-    create id_resolver * * ${pkgs.nfs-utils}/bin/nfsidmap -t 600 %k %d
-  '';
 
   cfg = config.services.nfs;
 
@@ -82,12 +79,18 @@ in
 
     systemd.packages = [ pkgs.nfs-utils ];
 
-    environment.systemPackages = [ pkgs.keyutils ];
-
     environment.etc = {
       "idmapd.conf".source = idmapdConfFile;
       "nfs.conf".source = nfsConfFile;
-      "request-key.conf".source = requestKeyConfFile;
+    };
+
+    programs.keyutils = {
+      enable = true;
+      keyPrograms = [{
+        op = "create";
+        type = "id_resolver";
+        command = "${pkgs.nfs-utils}/bin/nfsidmap -t 600 %k %d";
+      }];
     };
 
     systemd.services.nfs-blkmap =
