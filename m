From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gping: add a security wrapper to let it work
Date: Sun, 15 Nov 2020 16:48:20 +0000
Message-ID: <103918.patch.60838ef222f8@nixpkgs.nixlore.dev>
In-Reply-To: <103918@nixpkgs.nixlore.dev>
References: <103918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103918/commits/60838ef222f8c5fa6f59c1cd724e796757ff3827
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix    |  1 +
 nixos/modules/programs/gping.nix | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/modules/programs/gping.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0a38fa317305..608c790240d8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -128,6 +128,7 @@
   ./programs/gnome-documents.nix
   ./programs/gnome-terminal.nix
   ./programs/gpaste.nix
+  ./programs/gping.nix
   ./programs/gnupg.nix
   ./programs/gphoto2.nix
   ./programs/hamster.nix
diff --git a/nixos/modules/programs/gping.nix b/nixos/modules/programs/gping.nix
new file mode 100644
index 000000000000..2d0d9dfe2f40
--- /dev/null
+++ b/nixos/modules/programs/gping.nix
@@ -0,0 +1,25 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+
+  ###### interface
+  options = {
+    programs.gping = {
+      enable = mkEnableOption "gping utility";
+    };
+  };
+
+  ###### implementation
+  config = mkIf config.programs.gping.enable {
+    security.wrappers = {
+      ping = {
+        source = "${pkgs.gping.out}/bin/gping";
+        owner = "nobody";
+        group = "nogroup";
+        capabilities = "cap_net_raw+ep";
+      };
+    };
+  };
+}
