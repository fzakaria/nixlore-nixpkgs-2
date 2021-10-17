From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.dash-to-dock: unstable-2021-10-03 -> 70
Date: Sun, 17 Oct 2021 22:57:00 +0000
Message-ID: <142037.patch.2bb795bab24f@nixpkgs.nixlore.dev>
In-Reply-To: <142037@nixpkgs.nixlore.dev>
References: <142037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142037/commits/2bb795bab24f00d60b164ab40b504201a0cefa20
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/dash-to-dock/default.nix | 41 -------------------
 .../gnome/extensions/extensionOverrides.nix   |  4 ++
 .../gnome/extensions/manuallyPackaged.nix     |  1 -
 3 files changed, 4 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/extensions/dash-to-dock/default.nix

diff --git a/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix b/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix
deleted file mode 100644
index 5b1d110d46a5..000000000000
--- a/pkgs/desktops/gnome/extensions/dash-to-dock/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, glib
-, gettext
-, sassc
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-shell-extension-dash-to-dock";
-  version = "unstable-2021-10-03";
-
-  # temporarily switched to commit hash because GNOME 40 version is not released yet.
-  src = fetchFromGitHub {
-    owner = "micheleg";
-    repo = "dash-to-dock";
-    rev = "9605dd69fe86d4f92416299c3f62605e75827dd3";
-    sha256 = "0vrkiq5z2f11gqlfyis2rsnp6j25hwsp24s21vr55qkzkfszsigg";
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
-  };
-
-  meta = with lib; {
-    description = "A dock for the Gnome Shell";
-    homepage = "https://micheleg.github.io/dash-to-dock/";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ eperuffo jtojnar ];
-  };
-}
diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 17fec38a6efd..058f0c54ad29 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -11,6 +11,10 @@
 # the upstream repository's sources.
 super: super // {
 
+  "dash-to-dock@micxgx.gmail.com" = super."dash-to-dock@micxgx.gmail.com".overrideAttrs (old: {
+    meta.maintainers = with lib.maintainers; [ eperuffo jtojnar rhoriguchi ];
+  });
+
   "display-brightness-ddcutil@themightydeity.github.com" = super."display-brightness-ddcutil@themightydeity.github.com".overrideAttrs (old: {
     # Has a hard-coded path to a run-time dependency
     # https://github.com/NixOS/nixpkgs/issues/136111
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index 19d9861565fa..1c648e4a047c 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -3,7 +3,6 @@
   "arcmenu@arcmenu.com" = callPackage ./arcmenu { };
   "caffeine@patapon.info" = callPackage ./caffeine { };
   "clock-override@gnomeshell.kryogenix.org" = callPackage ./clock-override { };
-  "dash-to-dock@micxgx.gmail.com" = callPackage ./dash-to-dock { };
   "dash-to-panel@jderose9.github.com" = callPackage ./dash-to-panel { };
   "drop-down-terminal@gs-extensions.zzrough.org" = callPackage ./drop-down-terminal { };
   "EasyScreenCast@iacopodeenosee.gmail.com" = callPackage ./EasyScreenCast { };
