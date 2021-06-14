From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cowsay: init module
Date: Mon, 14 Jun 2021 19:41:08 +0000
Message-ID: <126876.patch.897c2bf4991b@nixpkgs.nixlore.dev>
In-Reply-To: <126876@nixpkgs.nixlore.dev>
References: <126876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126876/commits/897c2bf4991b9a8e3a9aeea161c49f38f4187868
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix     |  1 +
 nixos/modules/programs/cowsay.nix | 97 +++++++++++++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/programs/cowsay.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2938f79fb16a..5272bac444fe 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -126,6 +126,7 @@
   ./programs/chromium.nix
   ./programs/clickshare.nix
   ./programs/command-not-found/command-not-found.nix
+  ./programs/cowsay.nix
   ./programs/criu.nix
   ./programs/dconf.nix
   ./programs/digitalbitbox/default.nix
diff --git a/nixos/modules/programs/cowsay.nix b/nixos/modules/programs/cowsay.nix
new file mode 100644
index 000000000000..246444a8e589
--- /dev/null
+++ b/nixos/modules/programs/cowsay.nix
@@ -0,0 +1,97 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.cowsay;
+
+  mkCow = cow: ''
+    $the_cow = <<EOC;
+      ${builtins.replaceStrings [ "\n" ] [ "\n  " ] cow}
+    EOC
+  '';
+
+  mkCows = cows:
+    let
+      mkCowFile = name: cow: {
+        "cowsayCow${name}" = {
+          target = "cows/${name}.cow";
+          text = mkCow cow;
+        };
+      };
+    in mkMerge (attrsets.mapAttrsToList mkCowFile cows);
+
+in {
+  options.programs.cowsay = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to enable cowsay.
+        Might conflict with cowsay installed via other means.
+      '';
+    };
+
+    package = mkOption {
+      type = types.path;
+      description = ''
+        The cowsay package to use.
+      '';
+      default = pkgs.cowsay;
+      example = literalExample "pkgs.cowsay";
+    };
+
+    cows = mkOption {
+      type = types.attrsOf types.lines;
+      default = { };
+      description = ''
+        Set of cows; Backslashes have to be escaped
+      '';
+      example = lib.literalExample ''{
+        giraffe = \'\'
+          $thoughts
+           $thoughts
+            $thoughts
+               ^__^
+               (oo)
+               (__)
+                 \\ \\
+                  \\ \\
+                   \\ \\
+                    \\ \\
+                     \\ \\
+                      \\ \\
+                       \\ \\
+                        \\ \\______
+                         \\       )\\/\\/\\
+                          ||----w |
+                          ||     ||
+        \'\';
+      };'';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment = {
+      systemPackages = with pkgs; [
+        (writeShellScriptBin "cowsay" ''
+          export COWPATH="/etc/cows:${cfg.package}/share/cows"
+          exec "${cfg.package}/bin/cowsay" $@
+        '')
+        (writeShellScriptBin "cowthink" ''
+          export COWPATH="/etc/cows:${cfg.package}/share/cows"
+          exec "${cfg.package}/bin/cowthink" $@
+        '')
+        # only installs the man pages
+        #TODO: is there a way to fix conflicts that could arise when also using native-package-manager/nix-env/home-manager/nix-shell
+        (cowsay.overrideAttrs (oldAttrs: {
+          meta = oldAttrs.meta // {
+            outputsToInstall = [ "man" ];
+          };
+        }))
+      ];
+
+      etc = mkCows cfg.cows;
+    };
+  };
+}
