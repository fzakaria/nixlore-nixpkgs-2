From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.caffeine remove manual packaging and use extension overrides
Date: Sat, 20 Nov 2021 12:36:57 +0000
Message-ID: <146753.patch.195a579890f7@nixpkgs.nixlore.dev>
In-Reply-To: <146753@nixpkgs.nixlore.dev>
References: <146753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146753/commits/195a579890f79c2c2d8f5e4301f59aee325deb27
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/caffeine/default.nix     | 43 -------------------
 .../gnome/extensions/extensionOverrides.nix   |  4 ++
 .../gnome/extensions/manuallyPackaged.nix     |  1 -
 3 files changed, 4 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/extensions/caffeine/default.nix

diff --git a/pkgs/desktops/gnome/extensions/caffeine/default.nix b/pkgs/desktops/gnome/extensions/caffeine/default.nix
deleted file mode 100644
index 7ac5f916736e..000000000000
--- a/pkgs/desktops/gnome/extensions/caffeine/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, glib, gettext, bash }:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-shell-extension-caffeine";
-  version = "38";
-
-  src = fetchFromGitHub {
-    owner = "eonpatapon";
-    repo = "gnome-shell-extension-caffeine";
-    rev = "v${version}";
-    sha256 = "0dyagnjmk91h96xr98mc177c473bqpxcv86qf6g3kyh3arwa9shs";
-  };
-
-  passthru = {
-   extensionPortalSlug = "caffeine";
-   extensionUuid = "caffeine@patapon.info";
-  };
-
-  nativeBuildInputs = [
-    glib gettext
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    ${bash}/bin/bash ./update-locale.sh
-    glib-compile-schemas --strict --targetdir=caffeine@patapon.info/schemas/ caffeine@patapon.info/schemas
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/gnome-shell/extensions
-    cp -r "caffeine@patapon.info" $out/share/gnome-shell/extensions
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Fill the cup to inhibit auto suspend and screensaver";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ eperuffo ];
-    homepage = "https://github.com/eonpatapon/gnome-shell-extension-caffeine";
-  };
-}
diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 058f0c54ad29..e8f9fb9cfb33 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -11,6 +11,10 @@
 # the upstream repository's sources.
 super: super // {
 
+  "caffeine@patapon.info" = super."caffeine@patapon.info".overrideAttrs (old: {
+    meta.maintainers = with lib.maintainers; [ eperuffo ];
+  });
+
   "dash-to-dock@micxgx.gmail.com" = super."dash-to-dock@micxgx.gmail.com".overrideAttrs (old: {
     meta.maintainers = with lib.maintainers; [ eperuffo jtojnar rhoriguchi ];
   });
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index 1c648e4a047c..553d51de14d4 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -1,7 +1,6 @@
 { callPackage }:
 {
   "arcmenu@arcmenu.com" = callPackage ./arcmenu { };
-  "caffeine@patapon.info" = callPackage ./caffeine { };
   "clock-override@gnomeshell.kryogenix.org" = callPackage ./clock-override { };
   "dash-to-panel@jderose9.github.com" = callPackage ./dash-to-panel { };
   "drop-down-terminal@gs-extensions.zzrough.org" = callPackage ./drop-down-terminal { };
