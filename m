From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] kdeApplications: Build KDE PIM applications with Qt 5.15
Date: Thu, 24 Sep 2020 14:31:42 +0000
Message-ID: <98657.patch.78227d526b69@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/78227d526b69f4e9d09aceceb41bd53824a1cbef
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 79 +++++++++++++++++++++++++--------
 1 file changed, 60 insertions(+), 19 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c4d5fa64cc4..9d35999e3130 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10701,7 +10701,7 @@ in
   };
 
   # Does not actually depend on Qt 5
-  inherit (kdeFrameworks) extra-cmake-modules kapidox kdoctools;
+  inherit (kdeFrameworks) extra-cmake-modules kapidox;
 
   coccinelle = callPackage ../development/tools/misc/coccinelle {
     ocamlPackages = ocaml-ng.ocamlPackages_4_05;
@@ -14869,14 +14869,14 @@ in
     ### KDE FRAMEWORKS
 
     inherit (kdeFrameworks.override { libsForQt5 = self; })
-      attica baloo bluez-qt kactivities kactivities-stats
-      karchive kauth kbookmarks kcmutils kcalendarcore kcodecs kcompletion kconfig
-      kconfigwidgets kcoreaddons kcrash kdav kdbusaddons kdeclarative kdelibs4support
-      kdesignerplugin kdnssd kemoticons kfilemetadata kglobalaccel kguiaddons
-      khtml ki18n kiconthemes kidletime kimageformats kio kitemmodels kitemviews
-      kjobwidgets kjs kjsembed kmediaplayer knewstuff knotifications
-      knotifyconfig kpackage kparts kpeople kplotting kpty kross krunner
-      kservice ktexteditor ktextwidgets kunitconversion kwallet kwayland
+      attica baloo bluez-qt kactivities kactivities-stats karchive kauth
+      kbookmarks kcmutils kcalendarcore kcodecs kcompletion kconfig
+      kconfigwidgets kcoreaddons kcrash kdav kdbusaddons kdeclarative
+      kdelibs4support kdesignerplugin kdnssd kdoctools kemoticons kfilemetadata
+      kglobalaccel kguiaddons khtml ki18n kiconthemes kidletime kimageformats
+      kio kitemmodels kitemviews kjobwidgets kjs kjsembed kmediaplayer knewstuff
+      knotifications knotifyconfig kpackage kparts kpeople kplotting kpty kross
+      krunner kservice ktexteditor ktextwidgets kunitconversion kwallet kwayland
       kwidgetsaddons kwindowsystem kxmlgui kxmlrpcclient modemmanager-qt
       networkmanager-qt plasma-framework prison qqc2-desktop-style solid sonnet
       syntax-highlighting syndication threadweaver kirigami2 kholidays kpurpose
@@ -14889,7 +14889,8 @@ in
 
     ### KDE APPLICATIONS
 
-    inherit (kdeApplications.override { libsForQt5 = self; })
+    inherit
+      (import ../applications/kde { libsForQt5 = self; inherit lib fetchurl; })
       akonadi-calendar akonadi-contacts akonadi-import-wizard akonadi-mime
       akonadi-notes akonadi-search baloo-widgets calendarsupport eventviews
       grantleetheme incidenceeditor kalarmcal kcalutils kdegraphics-mobipocket
@@ -21310,18 +21311,58 @@ in
 
   kdeApplications =
     let
-      mkApplications = attrs:
-        import ../applications/kde attrs // {
-          # Okteta was removed from kde applications and will now be released independently
-          # Lets keep an alias for compatibility reasons
-          inherit okteta;
+      forQt512 =
+        import ../applications/kde {
+          libsForQt5 = libsForQt512;
+          inherit lib fetchurl;
         };
-      attrs = {
-        libsForQt5 = libsForQt512;
-        inherit lib fetchurl;
+      forQt515 =
+        import ../applications/kde {
+          libsForQt5 = libsForQt515;
+          inherit lib fetchurl;
+        };
+      default = {
+        inherit (forQt512)
+          akregator ark
+          bomber bovo
+          dolphin dragon
+          elisa
+          ffmpegthumbs filelight
+          granatier gwenview
+          k3b
+          kaddressbook kalzium kapptemplate kapman kate katomic
+          kblackbox kblocks kbounce
+          kcachegrind kcalc kcharselect kcolorchooser
+          kdenlive kdf kdialog kdiamond
+          keditbookmarks
+          kfind kfloppy
+          kget kgpg
+          khelpcenter
+          kig kigo killbots kitinerary
+          kleopatra klettres klines
+          kmag kmines kmix kmplot
+          knavalbattle knetwalk knights
+          kollision kolourpaint kompare konsole
+          krdc kreversi krfb
+          kshisen ksquares ksystemlog
+          kteatime ktimer ktouch kturtle
+          kwalletmanager kwave
+          marble minuet
+          okular
+          picmi
+          spectacle
+          yakuake;
+      };
+      overrides = {
+        inherit (forQt515) akonadi kmail kontact korganizer kpkpass;
+      };
+      compat = {
+        # Okteta was removed from kde applications and will now be released independently
+        # Lets keep an alias for compatibility reasons
+        inherit okteta;
       };
     in
-      recurseIntoAttrs (makeOverridable mkApplications attrs);
+      default // overrides // compat;
 
   inherit (kdeApplications)
     akonadi akregator ark
