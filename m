From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.night-theme-switcher: remove manual packaging
Date: Thu, 21 Apr 2022 12:17:05 +0000
Message-ID: <169578.patch.7aed82863364@nixpkgs.nixlore.dev>
In-Reply-To: <169578@nixpkgs.nixlore.dev>
References: <169578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169578/commits/7aed828633645235dcec46e5acb1a605e5e95469
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/manuallyPackaged.nix     |  1 -
 .../night-theme-switcher/default.nix          | 35 -------------------
 2 files changed, 36 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix

diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index 6e2f1f6f2620..f5087ca3a69a 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -9,7 +9,6 @@
   "gsconnect@andyholmes.github.io" = callPackage ./gsconnect { };
   "icon-hider@kalnitsky.org" = callPackage ./icon-hider { };
   "impatience@gfxmonk.net" = callPackage ./impatience { };
-  "nightthemeswitcher@romainvigier.fr" = callPackage ./night-theme-switcher { };
   "no-title-bar@jonaspoehler.de" = callPackage ./no-title-bar { };
   "paperwm@hedning:matrix.org" = callPackage ./paperwm { };
   "pidgin@muffinmad" = callPackage ./pidgin-im-integration { };
diff --git a/pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix b/pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix
deleted file mode 100644
index 8332d0afa4ac..000000000000
--- a/pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchFromGitLab, glib, gnome, unzip }:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-shell-extension-night-theme-switcher";
-  version = "53";
-
-  src = fetchFromGitLab {
-    owner = "rmnvgr";
-    repo = "nightthemeswitcher-gnome-shell-extension";
-    rev = version;
-    sha256 = "0dgnh1aj0y89jzfkpj8zs4gdbmyc1v8lbki2q30gld17ljv4l6lh";
-  };
-
-  nativeBuildInputs = [ unzip ];
-  buildInputs = [ glib gnome.gnome-shell ];
-
-  passthru = {
-    extensionUuid = "nightthemeswitcher@romainvigier.fr";
-    extensionPortalSlug = "night-theme-switcher";
-  };
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/gnome-shell/extensions/
-    unzip "build/nightthemeswitcher@romainvigier.fr.shell-extension.zip" -d "$out/share/gnome-shell/extensions/nightthemeswitcher@romainvigier.fr"
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Automatically change the GTK theme to dark variant when Night Light activates";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ jonafato ];
-    homepage = "https://gitlab.com/rmnvgr/nightthemeswitcher-gnome-shell-extension/";
-  };
-}
