From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mdevctl: init module
Date: Wed, 26 Oct 2022 12:36:44 +0000
Message-ID: <197901.patch.6757630b232c@nixpkgs.nixlore.dev>
In-Reply-To: <197901@nixpkgs.nixlore.dev>
References: <197901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197901/commits/6757630b232cac1751d33c5c72283df94bd92481
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/mdevctl.nix | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 nixos/modules/programs/mdevctl.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cffd73cd8b1f..90825aa3401f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -186,6 +186,7 @@
   ./programs/less.nix
   ./programs/liboping.nix
   ./programs/light.nix
+  ./programs/mdevctl.nix
   ./programs/mosh.nix
   ./programs/mininet.nix
   ./programs/msmtp.nix
diff --git a/nixos/modules/programs/mdevctl.nix b/nixos/modules/programs/mdevctl.nix
new file mode 100644
index 000000000000..2b7285233350
--- /dev/null
+++ b/nixos/modules/programs/mdevctl.nix
@@ -0,0 +1,18 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+let
+  cfg = config.programs.mdevctl;
+in {
+  options.programs.mdevctl = {
+    enable = mkEnableOption (lib.mdDoc "Mediated Device Management");
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = with pkgs; [ mdevctl ];
+
+    environment.etc."mdevctl.d/scripts.d/notifiers/.keep".text = "";
+    environment.etc."mdevctl.d/scripts.d/callouts/.keep".text = "";
+
+  };
+}
