From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nixos/dolphin: init
Date: Sun, 17 Sep 2023 13:08:22 +0000
Message-ID: <255675.patch.d54190feb2bc@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/d54190feb2bcc3afa00aa779a6744876685a8ff3
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/dolphin.nix | 46 ++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 nixos/modules/programs/dolphin.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d9e95b8207f2..04519772e3b4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -168,6 +168,7 @@
   ./programs/digitalbitbox/default.nix
   ./programs/direnv.nix
   ./programs/dmrconfig.nix
+  ./programs/dolphin.nix
   ./programs/droidcam.nix
   ./programs/dublin-traceroute.nix
   ./programs/ecryptfs.nix
diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
new file mode 100644
index 000000000000..cd0f51595cbb
--- /dev/null
+++ b/nixos/modules/programs/dolphin.nix
@@ -0,0 +1,46 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+{
+  meta.maintainers = with maintainers; [ MakiseKurisu ];
+
+  # interface
+  options.programs.dolphin = {
+    enable = mkEnableOption (mdDoc ''
+      Dolphin, the KDE file manager.
+
+      This option will install additional depencencies to mimic the experience
+      of Dolphin in a normal KDE Plasma setup
+    '');
+  };
+
+  # implementation
+  config = mkIf config.programs.dolphin.enable {
+
+    environment = {
+
+      # This is needed to have Konsole colorscheme files available in Dolphin
+      pathsToLink = [
+        "/share/konsole"
+      ];
+
+      # This is needed to select the Breeze theme
+      variables = {
+        QT_STYLE_OVERRIDE = "breeze";
+      };
+
+      systemPackages = with pkgs.libsForQt5; [
+        dolphin
+        konsole # for terminal panel
+        breeze-qt5 # for theme
+        breeze-icons # for icons
+      ];
+    };
+
+    services = {
+      udisks2.enable = true; # for mounting hard drives
+    };
+
+  };
+}
