From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxygen-sounds: init at 5.25.3
Date: Thu, 28 Jul 2022 16:12:31 +0000
Message-ID: <183381.patch.df2318949efc@nixpkgs.nixlore.dev>
In-Reply-To: <183381@nixpkgs.nixlore.dev>
References: <183381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183381/commits/df2318949efc22c6cb270868ce1812d2c60a2feb
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the notification sounds used all over the place by Plasma
components.
---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 2 ++
 pkgs/desktops/plasma-5/default.nix                      | 1 +
 pkgs/desktops/plasma-5/oxygen-sounds.nix                | 9 +++++++++
 3 files changed, 12 insertions(+)
 create mode 100644 pkgs/desktops/plasma-5/oxygen-sounds.nix

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 0d17d136798c..168b1f5aafda 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -340,6 +340,8 @@ in
             plasma-workspace
             plasma-workspace-wallpapers
 
+            oxygen-sounds
+
             breeze-icons
             pkgs.hicolor-icon-theme
 
diff --git a/pkgs/desktops/plasma-5/default.nix b/pkgs/desktops/plasma-5/default.nix
index 41cdc298e987..cb6052026290 100644
--- a/pkgs/desktops/plasma-5/default.nix
+++ b/pkgs/desktops/plasma-5/default.nix
@@ -131,6 +131,7 @@ let
       libksysguard = callPackage ./libksysguard {};
       milou = callPackage ./milou.nix {};
       oxygen = callPackage ./oxygen.nix {};
+      oxygen-sounds = callPackage ./oxygen-sounds.nix {};
       plasma-browser-integration = callPackage ./plasma-browser-integration.nix {};
       plasma-desktop = callPackage ./plasma-desktop {};
       plasma-disks = callPackage ./plasma-disks.nix {};
diff --git a/pkgs/desktops/plasma-5/oxygen-sounds.nix b/pkgs/desktops/plasma-5/oxygen-sounds.nix
new file mode 100644
index 000000000000..ddb5be869bea
--- /dev/null
+++ b/pkgs/desktops/plasma-5/oxygen-sounds.nix
@@ -0,0 +1,9 @@
+{
+  mkDerivation,
+  extra-cmake-modules,
+}:
+
+mkDerivation {
+  pname = "oxygen-sounds";
+  nativeBuildInputs = [ extra-cmake-modules ];
+}
