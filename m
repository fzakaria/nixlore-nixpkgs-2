From: "b3nj5m1n" <b3nj4m1n@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/swww: init at 0.7.3
Date: Mon, 24 Apr 2023 06:02:41 +0000
Message-ID: <227917.patch.eb9d84e22fba@nixpkgs.nixlore.dev>
In-Reply-To: <227917@nixpkgs.nixlore.dev>
References: <227917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227917/commits/eb9d84e22fba070324361c8dffa48f1157a15699
X-GitHub-Login: b3nj5m1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  9 ++++++
 .../manual/release-notes/rl-2305.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/wayland/swww.nix       | 29 +++++++++++++++++++
 4 files changed, 41 insertions(+)
 create mode 100644 nixos/modules/services/wayland/swww.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 201ba0545980..9d7f87b2c037 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1604,6 +1604,15 @@
     githubId = 9315;
     name = "Zhong Jianxin";
   };
+  b3nj5m1n = {
+    name = "Benjamin";
+    email = "b3nj4m1n@gmx.net";
+    github = "b3nj5m1n";
+    githubId = 47924309;
+    keys = [{
+      fingerprint = "9F7D 2083 BB22 0CEE B720  E068 309D 4C86 8984 9C5B";
+    }];
+  };
   b4dm4n = {
     email = "fabianm88@gmail.com";
     github = "B4dM4n";
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index a89c46152cab..a61b8e6e7835 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -53,6 +53,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [hyprland](https://github.com/hyprwm/hyprland), a dynamic tiling Wayland compositor that doesn't sacrifice on its looks. Available as [programs.hyprland](#opt-programs.hyprland.enable).
 
+- [swww](https://github.com/Horus645/swww/), a wayland wallpaper daemon. Available as [services.swww](#opt-services.swww.enable).
+
 - [minipro](https://gitlab.com/DavidGriffith/minipro/), an open source program for controlling the MiniPRO TL866xx series of chip programmers. Available as [programs.minipro](options.html#opt-programs.minipro.enable).
 
 - [stevenblack-blocklist](https://github.com/StevenBlack/hosts), A unified hosts file with base extensions for blocking unwanted websites. Available as [networking.stevenblack](options.html#opt-networking.stevenblack.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f1c459f75570..e90c0cf66696 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1139,6 +1139,7 @@
   ./services/video/unifi-video.nix
   ./services/video/v4l2-relayd.nix
   ./services/wayland/cage.nix
+  ./services/wayland/swww.nix
   ./services/web-apps/akkoma.nix
   ./services/web-apps/alps.nix
   ./services/web-apps/atlassian/confluence.nix
diff --git a/nixos/modules/services/wayland/swww.nix b/nixos/modules/services/wayland/swww.nix
new file mode 100644
index 000000000000..023089c6a4db
--- /dev/null
+++ b/nixos/modules/services/wayland/swww.nix
@@ -0,0 +1,29 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.swww;
+in
+{
+  options.services.swww.enable = mkEnableOption (lib.mdDoc "wallpaper daemon");
+
+  config = mkIf cfg.enable {
+    systemd.user.services."swww" = {
+      enable = true;
+      description = "wallpaper daemon";
+      after = [ "graphical-session.target" ];
+      requires = [ "graphical-session.target" ];
+      wantedBy = [ "graphical-session.target" ];
+      serviceConfig = {
+        Type = "notify";
+        ExecStart = "${pkgs.swww}/bin/swww init --no-daemon";
+        NotifyAccess = "all";
+      };
+      path = [ pkgs.swww ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ b3nj5m1n ];
+
+}
