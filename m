From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] budgie.budgie-gsettings-schemas: Update default settings
Date: Sat, 22 Apr 2023 00:48:03 +0000
Message-ID: <227526.patch.65b4919c4964@nixpkgs.nixlore.dev>
In-Reply-To: <227526@nixpkgs.nixlore.dev>
References: <227526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227526/commits/65b4919c4964fc163fbd1fb6f55066e8780e552a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Budgie Menu now shows the default icon instead of a fallback.
- Added Firefox and removed MATE Terminal from the icon tasklist pinned apps.
- Keep the default single-click activation policy on Budgie Desktop View.
- Show mounted volumes on Budgie Desktop View.
- Remove settings that don't apply to Budgie.

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 .../budgie/budgie-gsettings-overrides/default.nix        | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix b/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
index c9e2632b62f9..6516498dea89 100644
--- a/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
+++ b/pkgs/desktops/budgie/budgie-gsettings-overrides/default.nix
@@ -31,24 +31,23 @@ let
     font-name="Noto Sans 10"
     document-font-name="Noto Sans 10"
     monospace-font-name="Hack 10"
-    enable-hot-corners=true
 
     [org.gnome.desktop.wm.preferences:Budgie]
     titlebar-font="Noto Sans Bold 10"
 
-    [org.gnome.mutter:Budgie]
-    workspaces-only-on-primary=true
+    [com.solus-project.budgie-menu:Budgie]
+    use-default-menu-icon=true
 
     [com.solus-project.budgie-panel:Budgie]
     dark-theme=false
     builtin-theme=false
 
     [com.solus-project.icon-tasklist:Budgie]
-    pinned-launchers=["nemo.desktop", "vlc.desktop", "mate-terminal.desktop"]
+    pinned-launchers=["nemo.desktop", "firefox.desktop", "vlc.desktop"]
 
     [org.buddiesofbudgie.budgie-desktop-view:Budgie]
     show=true
-    click-policy="double"
+    show-active-mounts=true
     terminal="${mate.mate-terminal}/bin/mate-terminal"
 
     ${extraGSettingsOverrides}
