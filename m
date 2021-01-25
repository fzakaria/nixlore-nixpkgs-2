From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] nixos/shells-pkgs: added environment.shellPkgs option
Date: Mon, 25 Jan 2021 12:10:55 +0000
Message-ID: <110762.patch.8548816cb600@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/8548816cb60085fb1f19dce6a38847484671c092
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-pkgs.nix | 43 ++++++++++++++++++++++++++++
 nixos/modules/module-list.nix        |  1 +
 2 files changed, 44 insertions(+)
 create mode 100644 nixos/modules/config/shells-pkgs.nix

diff --git a/nixos/modules/config/shells-pkgs.nix b/nixos/modules/config/shells-pkgs.nix
new file mode 100644
index 000000000000..37c50eeff12a
--- /dev/null
+++ b/nixos/modules/config/shells-pkgs.nix
@@ -0,0 +1,43 @@
+{ config, pkgs, lib, ... }:
+with lib;
+let
+  cfg = config.environment.shellPkgs;
+  lsMod = m: with types; listOf submodule m;
+  nvp = attrsets.nameValuePair;
+  phases = [ "shellInit" "promptInit" "loginShellInit" "interactiveShellInit" ];
+  shells = [ "bash" "fish" "zsh" ];
+
+  shModule = sh: phase:
+    let
+      phase_sh = phase + "_" + sh;
+      getPlugin = attrset.attrByPath [ phase_sh ] null;
+      plugins = builtins.filter (p: null != (getPlugin p)) cfg;
+    in {
+      options.environment.shellPkgs = mkOption {
+        type = lsMod {
+          options = nvp phase_sh (mkOption {
+            type = with types; nullOr path;
+            default = null;
+            description = ''
+              Path to a script that will be added to ${sh}.${phase}.
+            '';
+          });
+        };
+      };
+
+      config.programs = nvp sh (nvp phase (mkMerge (map (p: "source '${getPlugin p}'\n") plugins)));
+    };
+
+in {
+  imports = lists.concatMap
+    (f: map f phases)
+    (map shModule shells);
+  options.environment.shellPkgs = mkOption {
+    default = [ ];
+    description = ''
+      A list of packages that will be added to the various phases of various shells.
+    '';
+    type =
+      lsMod { freeformType = with types; oneOf [ package (submodule { }) ]; };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 902fffd60f9b..3754776b37bc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -29,6 +29,7 @@
   ./config/qt5.nix
   ./config/resolvconf.nix
   ./config/shells-environment.nix
+  ./config/shells-pkgs.nix
   ./config/swap.nix
   ./config/sysctl.nix
   ./config/system-environment.nix
