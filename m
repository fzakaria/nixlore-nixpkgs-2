From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/shell: added environment.shellFiles option
Date: Tue, 09 Jun 2020 16:17:26 +0000
Message-ID: <89943.patch.2567f48a09c8@nixpkgs.nixlore.dev>
In-Reply-To: <89943@nixpkgs.nixlore.dev>
References: <89943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89943/commits/2567f48a09c8c429de921e3495246e72d3a5a17c
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shell-files.nix | 49 ++++++++++++++++++++++++++++
 nixos/modules/module-list.nix        |  1 +
 2 files changed, 50 insertions(+)
 create mode 100644 nixos/modules/config/shell-files.nix

diff --git a/nixos/modules/config/shell-files.nix b/nixos/modules/config/shell-files.nix
new file mode 100644
index 000000000000..7821bf8f292e
--- /dev/null
+++ b/nixos/modules/config/shell-files.nix
@@ -0,0 +1,49 @@
+{config, lib, ...}:
+let
+  shells = [ "bash" "zsh" "fish" ];
+  phaseDesc = {
+    interactiveShellInit = "during interactive shell initialisation";
+    loginShellInit = "during login shell initialisation";
+    promptInit = "to initialise the prompt";
+    shellInit = "during shell initialisation";
+  };
+  phases = lib.attrsets.mapAttrsToList (n: v: n) phaseDesc;
+
+  inherit (lib) types mkOption mkIf mkMerge;
+  inherit (lib.lists) concatMap;
+  shPkgsFn = sh: phase: {config,...}: {
+    options."${sh}_${phase}" = mkOption {
+      description = ''
+        File to be sourced by ${sh} ${phaseDesc.${phase}}.
+      '';
+      type = with types; nullOr path;
+      default = null;
+    };
+  };
+  shPkgs = {config,...}:{
+    imports = concatMap
+      (f: map f phases)
+      (map shPkgsFn shells);
+  };
+
+  cfg = config.environment.shellFiles;
+  mkPhase =
+    sh: phase: map (mod: { "${phase}" =
+      mkIf (null != mod."${sh}_${phase}") "source ${mod."${sh}_${phase}"}";
+    }) cfg;
+  mkSh = sh: mkMerge (concatMap (mkPhase sh) phases);
+in {
+  options.environment.shellFiles = mkOption {
+    description = ''
+      Files to be sourced by various initialization shell scripts.
+    '';
+    type = with types;listOf (submodule shPkgs);
+    default = [];
+  };
+  config.programs = {
+    bash = mkSh "bash";
+    fish = mkSh "fish";
+    # TODO: integration with zplugin
+    zsh = mkSh "zsh";
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 978d33e75852..004eeab549de 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -29,6 +29,7 @@
   ./config/qt5.nix
   ./config/resolvconf.nix
   ./config/shells-environment.nix
+  ./config/shell-files.nix
   ./config/swap.nix
   ./config/sysctl.nix
   ./config/system-environment.nix
