From: "InternetUnexplorer" <internetunexplorer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/plasma5: add kwinPackage option
Date: Sun, 10 Jan 2021 23:32:24 +0000
Message-ID: <108987.patch.bd5670da44a0@nixpkgs.nixlore.dev>
In-Reply-To: <108987@nixpkgs.nixlore.dev>
References: <108987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108987/commits/bd5670da44a0722706028e3a7029b037c6362757
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/plasma5.nix        | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 5f1c099c283d..247302f96f10 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -153,6 +153,14 @@ in
         description = "Enable the Plasma 5 (KDE 5) desktop environment.";
       };
 
+      kwinPackage = mkOption {
+        type = types.package;
+        default = pkgs.kwin;
+        defaultText = "pkgs.kwin";
+        example = literalExample "pkgs.kwin-lowlatency";
+        description = "KWin package to use.";
+      };
+
       phononBackend = mkOption {
         type = types.enum [ "gstreamer" "vlc" ];
         default = "gstreamer";
@@ -201,7 +209,7 @@ in
         kcheckpass.source = "${lib.getBin plasma5.kscreenlocker}/libexec/kcheckpass";
         start_kdeinit.source = "${lib.getBin pkgs.kdeFrameworks.kinit}/libexec/kf5/start_kdeinit";
         kwin_wayland = {
-          source = "${lib.getBin plasma5.kwin}/bin/kwin_wayland";
+          source = "${lib.getBin cfg.kwinPackage}/bin/kwin_wayland";
           capabilities = "cap_sys_nice+ep";
         };
       };
@@ -274,7 +282,6 @@ in
           kscreenlocker
           ksysguard
           kwayland
-          kwin
           kwrited
           libkscreen
           libksysguard
@@ -284,6 +291,7 @@ in
           polkit-kde-agent
           spectacle
           systemsettings
+          cfg.kwinPackage
 
           plasma-desktop
           plasma-workspace
