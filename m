From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/47] nixos/desktops/deepin: new option programs.dde-calendar.enable
Date: Tue, 07 Jul 2020 19:35:49 +0000
Message-ID: <92625.patch.4609228efaae@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/4609228efaae519bf02d397d542e8bfd5ad6a411
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index 2eff7b94ff16..2225dfa0c8c2 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -22,6 +22,8 @@
       that helps to launch applications faster.
     ";
 
+    programs.dde-calendar.enable = lib.mkEnableOption "Deepin calendar";
+
   };
 
 
@@ -39,7 +41,6 @@
 
       environment.systemPackages = [
         pkgs.deepin.dde-api
-        pkgs.deepin.dde-calendar
         pkgs.deepin.dde-control-center
         pkgs.deepin.dde-daemon
         pkgs.deepin.dde-dock
@@ -52,7 +53,6 @@
 
       services.dbus.packages = [
         pkgs.deepin.dde-api
-        pkgs.deepin.dde-calendar
         pkgs.deepin.dde-control-center
         pkgs.deepin.dde-daemon
         pkgs.deepin.dde-dock
@@ -114,6 +114,7 @@
 
       services.deepin.deepin-menu.enable = true;
       services.deepin.deepin-turbo.enable = true;
+      programs.dde-calendar.enable = true;
     })
 
     (lib.mkIf config.services.deepin.deepin-menu.enable {
@@ -125,6 +126,11 @@
       systemd.packages = [ pkgs.deepin.deepin-turbo ];
     })
 
+    (lib.mkIf config.programs.dde-calendar.enable {
+      environment.systemPackages = [ pkgs.deepin.dde-calendar ];
+      services.dbus.packages = [ pkgs.deepin.dde-calendar ];
+    })
+
   ];
 
 }
