From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.dash-to-dock: remove manual packaging
Date: Fri, 16 Jun 2023 20:09:45 +0000
Message-ID: <238134.patch.6b5550f4afd8@nixpkgs.nixlore.dev>
In-Reply-To: <238134@nixpkgs.nixlore.dev>
References: <238134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238134/commits/6b5550f4afd8c9fc1390321ae73f14d72683d62c
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/dash-to-dock/default.nix | 47 -------------------
 .../gnome/extensions/extensionOverrides.nix   |  4 ++
 .../gnome/extensions/manuallyPackaged.nix     |  1 -
 3 files changed, 4 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/extensions/dash-to-dock/default.nix

diff --git a/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix b/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix
deleted file mode 100644
index 51681584672c..000000000000
--- a/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, glib
-, gettext
-, sassc
-, gitUpdater
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-shell-extension-dash-to-dock";
-  version = "80";
-
-  # Temporarily switched to commit hash because stable version is buggy.
-  src = fetchFromGitHub {
-    owner = "micheleg";
-    repo = "dash-to-dock";
-    rev = "extensions.gnome.org-v${version}";
-    sha256 = "sha256-b9XdLd4tcgp+B8HDlJZXjpJI3x5KE/YwckKd9+VA2Sk=";
-  };
-
-  nativeBuildInputs = [
-    glib
-    gettext
-    sassc
-  ];
-
-  makeFlags = [
-    "INSTALLBASE=${placeholder "out"}/share/gnome-shell/extensions"
-  ];
-
-  passthru = {
-    extensionUuid = "dash-to-dock@micxgx.gmail.com";
-    extensionPortalSlug = "dash-to-dock";
-
-    updateScript = gitUpdater {
-      rev-prefix = "extensions.gnome.org-v";
-    };
-  };
-
-  meta = with lib; {
-    description = "A dock for the Gnome Shell";
-    homepage = "https://micheleg.github.io/dash-to-dock/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ eperuffo jtojnar rhoriguchi ];
-  };
-}
diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 394abf3577eb..491ab01387b5 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -42,6 +42,10 @@ super: lib.trivial.pipe super [
     meta.maintainers = with lib.maintainers; [ eperuffo ];
   }))
 
+  (patchExtension "dash-to-dock@micxgx.gmail.com" (old: {
+    meta.maintainers = with lib.maintainers; [ rhoriguchi ];
+  }))
+
   (patchExtension "ddterm@amezin.github.com" (old: {
     # Requires gjs, zenity & vte via the typelib
     nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index 37627846a62c..80a71dd2cde3 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -3,7 +3,6 @@
   "arcmenu@arcmenu.com" = callPackage ./arcmenu { };
   "argos@pew.worldwidemann.com" = callPackage ./argos { };
   "clock-override@gnomeshell.kryogenix.org" = callPackage ./clock-override { };
-  "dash-to-dock@micxgx.gmail.com" = callPackage ./dash-to-dock { };
   "drop-down-terminal@gs-extensions.zzrough.org" = callPackage ./drop-down-terminal { };
   "EasyScreenCast@iacopodeenosee.gmail.com" = callPackage ./EasyScreenCast { };
   "gsconnect@andyholmes.github.io" = callPackage ./gsconnect { };
