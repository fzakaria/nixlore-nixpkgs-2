From: "Suwon Park" <sepiabrown@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] chrome-remote-desktop: fixed redundant overlay
Date: Thu, 03 Feb 2022 09:11:51 +0000
Message-ID: <157962.patch.a0de3c6cad59@nixpkgs.nixlore.dev>
In-Reply-To: <157962@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962/commits/a0de3c6cad5901671da9c99605caa35ed1d31b7b
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/chrome-remote-desktop.nix      | 23 ++++++++-----------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/chrome-remote-desktop.nix b/nixos/modules/services/networking/chrome-remote-desktop.nix
index c59a0272c8d3..9ae31ff0ec07 100644
--- a/nixos/modules/services/networking/chrome-remote-desktop.nix
+++ b/nixos/modules/services/networking/chrome-remote-desktop.nix
@@ -2,6 +2,7 @@
 with lib;
 let
   cfg = config.services.chrome-remote-desktop;
+  chrome-remote-desktop = pkgs.chrome-remote-desktop.override { enableNewSession = cfg.newSession; };
 in {
   options.services.chrome-remote-desktop = {
     enable = mkEnableOption "Chrome Remote Desktop";
@@ -21,22 +22,16 @@ in {
   };
 
   config = mkIf cfg.enable {
-    nixpkgs.overlays = [(final: prev: {
-      chrome-remote-desktop_final = final.chrome-remote-desktop.override {
-        enableNewSession = cfg.newSession;
-      };
-    })];
-
     environment = {
       etc = {
-        "chromium/native-messaging-hosts/com.google.chrome.remote_assistance.json".source = "${pkgs.chrome-remote-desktop_final}/etc/opt/chrome/native-messaging-hosts/com.google.chrome.remote_assistance.json";
-        "chromium/native-messaging-hosts/com.google.chrome.remote_desktop.json".source = "${pkgs.chrome-remote-desktop_final}/etc/opt/chrome/native-messaging-hosts/com.google.chrome.remote_desktop.json";
+        "chromium/native-messaging-hosts/com.google.chrome.remote_assistance.json".source = "${chrome-remote-desktop}/etc/opt/chrome/native-messaging-hosts/com.google.chrome.remote_assistance.json";
+        "chromium/native-messaging-hosts/com.google.chrome.remote_desktop.json".source = "${chrome-remote-desktop}/etc/opt/chrome/native-messaging-hosts/com.google.chrome.remote_desktop.json";
       };
-      systemPackages = [ pkgs.chrome-remote-desktop_final ];
+      systemPackages = [ chrome-remote-desktop ];
     };
 
     security = {
-      wrappers.crd-user-session.source = "${pkgs.chrome-remote-desktop_final}/opt/google/chrome-remote-desktop/user-session";
+      wrappers.crd-user-session.source = "${chrome-remote-desktop}/opt/google/chrome-remote-desktop/user-session";
       wrappers.crd-user-session.owner = cfg.user;
       wrappers.crd-user-session.group = "chrome-remote-desktop";
       pam.services.chrome-remote-desktop.text = ''
@@ -52,7 +47,7 @@ in {
     users.users.${cfg.user}.extraGroups = [ "chrome-remote-desktop" ];
 
     systemd.packages = [
-      pkgs.chrome-remote-desktop_final
+      chrome-remote-desktop
     ];
 
     # Reference : ${pkgs.chrome-remote-desktop}/lib/systemd/system/chrome-remote-desktop@.service
@@ -66,9 +61,9 @@ in {
         Environment = "XDG_SESSION_CLASS=user XDG_SESSION_TYPE=x11";
         PAMName = "chrome-remote-desktop";
         TTYPath = "/dev/chrome-remote-desktop";
-        ExecStart = "${pkgs.chrome-remote-desktop_final}/opt/google/chrome-remote-desktop/chrome-remote-desktop --start --new-session";
-        ExecReload = "${pkgs.chrome-remote-desktop_final}/opt/google/chrome-remote-desktop/chrome-remote-desktop --reload";
-        ExecStop = "${pkgs.chrome-remote-desktop_final}/opt/google/chrome-remote-desktop/chrome-remote-desktop --stop";
+        ExecStart = "${chrome-remote-desktop}/opt/google/chrome-remote-desktop/chrome-remote-desktop --start --new-session";
+        ExecReload = "${chrome-remote-desktop}/opt/google/chrome-remote-desktop/chrome-remote-desktop --reload";
+        ExecStop = "${chrome-remote-desktop}/opt/google/chrome-remote-desktop/chrome-remote-desktop --stop";
         StandardOutput = "journal";
         StandardError = "inherit";
         RestartForceExitStatus = "41";
