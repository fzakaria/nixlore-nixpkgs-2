From: "diffumist" <git@diffumist.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/latte-dock: init
Date: Fri, 22 Oct 2021 13:44:24 +0000
Message-ID: <142568.patch.e995b72d9aa3@nixpkgs.nixlore.dev>
In-Reply-To: <142568@nixpkgs.nixlore.dev>
References: <142568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142568/commits/e995b72d9aa31b85a1eee79033d5bb6c4d94e010
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/latte-dock.nix         | 24 +++++++++++++++++++
 pkgs/applications/misc/latte-dock/default.nix |  4 ----
 3 files changed, 25 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/programs/latte-dock.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df35a57d047f..81cda37861cc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -160,6 +160,7 @@
   ./programs/java.nix
   ./programs/kdeconnect.nix
   ./programs/kbdlight.nix
+  ./programs/latte-dock.nix
   ./programs/less.nix
   ./programs/liboping.nix
   ./programs/light.nix
diff --git a/nixos/modules/programs/latte-dock.nix b/nixos/modules/programs/latte-dock.nix
new file mode 100644
index 000000000000..c2977294c9ca
--- /dev/null
+++ b/nixos/modules/programs/latte-dock.nix
@@ -0,0 +1,24 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.latte-dock;
+in
+{
+  meta.maintainers = [ maintainers.diffumist ];
+
+  ###### interface
+  options.programs.latte-dock = {
+    enable = mkEnableOption "Latte Dock";
+  };
+
+  ###### implementation
+  config = mkIf cfg.enable {
+    systemd.user.services.latte-dock = {
+      script = "${pkgs.latte-dock}/bin/latte-dock";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+    };
+  };
+}
diff --git a/pkgs/applications/misc/latte-dock/default.nix b/pkgs/applications/misc/latte-dock/default.nix
index b1ba73566999..981c14726f71 100644
--- a/pkgs/applications/misc/latte-dock/default.nix
+++ b/pkgs/applications/misc/latte-dock/default.nix
@@ -19,10 +19,6 @@ mkDerivation rec {
   patches = [
     ./0001-close-user-autostart.patch
   ];
-  fixupPhase = ''
-    mkdir -p $out/etc/xdg/autostart
-    cp $out/share/applications/org.kde.latte-dock.desktop $out/etc/xdg/autostart
-  '';
 
   meta = with lib; {
     description = "Dock-style app launcher based on Plasma frameworks";
