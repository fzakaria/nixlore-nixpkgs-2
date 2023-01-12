From: "Airradda" <git@airradda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/stash-bin: init
Date: Thu, 12 Jan 2023 04:57:53 +0000
Message-ID: <210307.patch.b12ca265772f@nixpkgs.nixlore.dev>
In-Reply-To: <210307@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307/commits/b12ca265772f439f76c443d443356850934d2bc1
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/misc/stash-bin.nix | 117 ++++++++++++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 nixos/modules/services/misc/stash-bin.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 75dabe772ea7..f84b5419d945 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -671,6 +671,7 @@
   ./services/misc/spice-webdavd.nix
   ./services/misc/ssm-agent.nix
   ./services/misc/sssd.nix
+  ./services/misc/stash-bin.nix
   ./services/misc/subsonic.nix
   ./services/misc/sundtek.nix
   ./services/misc/svnserve.nix
diff --git a/nixos/modules/services/misc/stash-bin.nix b/nixos/modules/services/misc/stash-bin.nix
new file mode 100644
index 000000000000..2477b0e21063
--- /dev/null
+++ b/nixos/modules/services/misc/stash-bin.nix
@@ -0,0 +1,117 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.stash;
+  opt = options.services.stash;
+
+in
+{
+
+  options.services.stash = {
+    enable = mkEnableOption (mdDoc "Stash");
+
+    user = mkOption {
+      type = types.str;
+      default = "stash";
+      description = mdDoc "User account under which Stash runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "stash";
+      description = mdDoc "Group under which Stash runs.";
+    };
+
+    host = mkOption {
+      type = types.str;
+      default = "0.0.0.0";
+      description = mdDoc "The ip address for the host that stash is listening to.";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 9999;
+      description = mdDoc "The port that stash serves to.";
+    };
+
+    externalHost = mkOption {
+      type = types.str;
+      default = "";
+      description = mdDoc "Needed in some cases when you use a reverse proxy.";
+    };
+
+    dataDir = mkOption {
+      type = types.path;
+      default = "/var/lib/stash";
+      description = mdDoc "Path where to store data files.";
+    };
+
+    package = mkPackageOptionMD pkgs "stash" {};
+};
+
+  config = mkIf cfg.enable (
+    let
+      stashPython = pkgs.python3.withPackages (ps: with ps; [
+        cloudscraper
+        configparser
+        progressbar
+        requests
+      ]);
+      stashPackages = with pkgs; [
+        stashPython
+        bashInteractive
+        openssl
+        sqlite
+        ffmpeg
+      ];
+    in
+    {
+      systemd.services.stash = {
+        description = mdDoc "Stash daemon";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = {
+          HOME = "%S/stash";
+          STASH_HOST = cfg.host;
+          STASH_PORT = toString cfg.port;
+          STASH_EXTERNAL_HOST = toString cfg.externalHost;
+        };
+
+        path = stashPackages;
+
+        preStart = ''
+          mkdir -p ~/.stash && chmod 0700 ~/.stash;
+          rm -f ~/.stash/ffmpeg && ln -s ${cfg.ffmpegPkg}/bin/ffmpeg ~/.stash/ffmpeg;
+          rm -f ~/.stash/ffprobe && ln -s ${cfg.ffmpegPkg}/bin/ffprobe ~/.stash/ffprobe;
+        '';
+
+        serviceConfig = {
+          Type = "simple";
+          Restart = "on-failure";
+          DynamicUser = true;
+          StateDirectory = "stash";
+          ExecStart = "${cfg.package}/bin/stash --nowbrowser";
+        };
+      };
+
+      users.users = mkMerge [
+        (mkIf (cfg.user == "stash") {
+          stash = {
+            isSystemUser = true;
+            group = cfg.group;
+            home = cfg.dataDir;
+            createHome = true;
+          };
+        })
+        (attrsets.setAttrByPath [ cfg.user "packages" ] ([ cfg.package ] ++ stashPackages))
+      ];
+
+      users.groups = optionalAttrs (cfg.group == "stash") {
+        stash = { };
+      };
+    }
+  );
+}
