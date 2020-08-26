From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/spice-webdavd: init
Date: Wed, 26 Aug 2020 01:22:08 +0000
Message-ID: <96325.patch.d8a30c1a7c33@nixpkgs.nixlore.dev>
In-Reply-To: <96325@nixpkgs.nixlore.dev>
References: <96325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96325/commits/d8a30c1a7c33f765934c3586279ebcc90917b53d
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

spice-webdavd installed in the guest allows file sharing with the host.
---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/spice-webdavd.nix | 27 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/modules/services/misc/spice-webdavd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df68b8ceb04c..4fdd7b593328 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -499,6 +499,7 @@
   ./services/misc/snapper.nix
   ./services/misc/sonarr.nix
   ./services/misc/spice-vdagentd.nix
+  ./services/misc/spice-webdavd.nix
   ./services/misc/ssm-agent.nix
   ./services/misc/sssd.nix
   ./services/misc/subsonic.nix
diff --git a/nixos/modules/services/misc/spice-webdavd.nix b/nixos/modules/services/misc/spice-webdavd.nix
new file mode 100644
index 000000000000..d76cec163489
--- /dev/null
+++ b/nixos/modules/services/misc/spice-webdavd.nix
@@ -0,0 +1,27 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+let
+  cfg = config.services.spice-webdavd;
+in
+{
+  options = {
+    services.spice-webdavd = {
+      enable = mkEnableOption "Spice guest WebDAV daemon";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [ pkgs.phodav.udev ];
+
+    systemd.services.spice-webdavd = {
+      # Config guided by https://gitlab.gnome.org/GNOME/phodav/-/blob/master/data/spice-webdavd.service
+      description = "webdav daemon for Spice guests";
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${pkgs.phodav}/bin/spice-webdavd -p 9843";
+        Restart = "on-success";
+      };
+    };
+  };
+}
