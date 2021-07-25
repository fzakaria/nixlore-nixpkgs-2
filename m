From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spaceship-prompt: init module
Date: Sun, 25 Jul 2021 01:30:48 +0000
Message-ID: <131411.patch.379606883853@nixpkgs.nixlore.dev>
In-Reply-To: <131411@nixpkgs.nixlore.dev>
References: <131411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131411/commits/379606883853caff1fa817c3d35c73cf71db284e
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/programs/zsh/spaceship-prompt.nix | 28 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 nixos/modules/programs/zsh/spaceship-prompt.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4d1700ed99af..b9789b5b3b0c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -208,6 +208,7 @@
   ./programs/yabar.nix
   ./programs/zmap.nix
   ./programs/zsh/oh-my-zsh.nix
+  ./programs/zsh/spaceship-prompt.nix
   ./programs/zsh/zsh.nix
   ./programs/zsh/zsh-autoenv.nix
   ./programs/zsh/zsh-autosuggestions.nix
diff --git a/nixos/modules/programs/zsh/spaceship-prompt.nix b/nixos/modules/programs/zsh/spaceship-prompt.nix
new file mode 100644
index 000000000000..e1da4bb94f3f
--- /dev/null
+++ b/nixos/modules/programs/zsh/spaceship-prompt.nix
@@ -0,0 +1,28 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.zsh.spaceship-prompt;
+in {
+  options = {
+    programs.zsh.spaceship-prompt = {
+      enable = mkEnableOption "spaceship-prompt";
+      package = mkOption {
+        default = pkgs.spaceship-prompt;
+        defaultText = "pkgs.spaceship-prompt";
+        description = ''
+          Package to install `spaceship-prompt`
+        '';
+        type = types.package;
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    programs.zsh.interactiveShellInit = ''
+      source ${cfg.package}/lib/spaceship-prompt/spaceship.zsh
+    '';
+  };
+}
