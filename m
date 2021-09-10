From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs.maven: add basic config to add package and set env variables
Date: Fri, 10 Sep 2021 22:45:28 +0000
Message-ID: <137323.patch.8c308f6f75f9@nixpkgs.nixlore.dev>
In-Reply-To: <137323@nixpkgs.nixlore.dev>
References: <137323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137323/commits/8c308f6f75f9744a02f66ffa96761168bf0c507a
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix    |  1 +
 nixos/modules/programs/maven.nix | 30 ++++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/programs/maven.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1998a309035b..06aab586aadf 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -160,6 +160,7 @@
   ./programs/less.nix
   ./programs/liboping.nix
   ./programs/light.nix
+  ./programs/maven.nix
   ./programs/mosh.nix
   ./programs/mininet.nix
   ./programs/msmtp.nix
diff --git a/nixos/modules/programs/maven.nix b/nixos/modules/programs/maven.nix
new file mode 100644
index 000000000000..3b46fb4c499b
--- /dev/null
+++ b/nixos/modules/programs/maven.nix
@@ -0,0 +1,30 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.maven;
+in {
+  options = {
+    programs.maven = {
+      enable = mkEnableOption "maven";
+
+      package = mkOption {
+        type = types.path;
+        description = "The maven package version";
+        default = pkgs.maven;
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      systemPackages = [ cfg.package ];
+
+      variables = rec {
+        M2 = "${M2_HOME}/bin";
+        M2_HOME = "${cfg.package}/maven";
+      };
+    };
+  };
+}
