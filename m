From: "k4leg" <python.bogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma5: add environment.plasma5.excludePackages option
Date: Tue, 13 Jul 2021 13:40:46 +0000
Message-ID: <130098.patch.8edd442a9f0b@nixpkgs.nixlore.dev>
In-Reply-To: <130098@nixpkgs.nixlore.dev>
References: <130098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130098/commits/8edd442a9f0bf3a2fd636a235a2253813092ec0d
X-GitHub-Login: k4leg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/plasma5.nix | 227 +++++++++---------
 1 file changed, 118 insertions(+), 109 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index b6be524aea66..78509fa0a000 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -174,6 +174,13 @@ in
       };
     };
 
+    environment.plasma5.excludePackages = mkOption {
+      default = [ ];
+      example = literalExample "[ pkgs.plasma5Packages.konsole ]";
+      type = types.listOf types.package;
+      description = "Which packages Plasma 5 (KDE 5) should exclude from the default environment";
+    };
+
   };
 
   imports = [
@@ -212,115 +219,117 @@ in
       '';
 
       environment.systemPackages =
-        with libsForQt5;
-        with plasma5; with kdeGear; with kdeFrameworks;
-        [
-          frameworkintegration
-          kactivities
-          kauth
-          kcmutils
-          kconfig
-          kconfigwidgets
-          kcoreaddons
-          kdoctools
-          kdbusaddons
-          kdeclarative
-          kded
-          kdesu
-          kdnssd
-          kemoticons
-          kfilemetadata
-          kglobalaccel
-          kguiaddons
-          kiconthemes
-          kidletime
-          kimageformats
-          kinit
-          kirigami2  # In system profile for SDDM theme. TODO: wrapper.
-          kio
-          kjobwidgets
-          knewstuff
-          knotifications
-          knotifyconfig
-          kpackage
-          kparts
-          kpeople
-          krunner
-          kservice
-          ktextwidgets
-          kwallet
-          kwallet-pam
-          kwalletmanager
-          kwayland
-          kwidgetsaddons
-          kxmlgui
-          kxmlrpcclient
-          plasma-framework
-          solid
-          sonnet
-          threadweaver
-
-          breeze-qt5
-          kactivitymanagerd
-          kde-cli-tools
-          kdecoration
-          kdeplasma-addons
-          kgamma5
-          khotkeys
-          kinfocenter
-          kmenuedit
-          kscreen
-          kscreenlocker
-          ksysguard
-          kwayland
-          kwin
-          kwrited
-          libkscreen
-          libksysguard
-          milou
-          plasma-browser-integration
-          plasma-integration
-          polkit-kde-agent
-          spectacle
-          systemsettings
-
-          plasma-desktop
-          plasma-workspace
-          plasma-workspace-wallpapers
-
-          dolphin
-          dolphin-plugins
-          ffmpegthumbs
-          kdegraphics-thumbnailers
-          khelpcenter
-          kio-extras
-          konsole
-          oxygen
-          print-manager
-
-          breeze-icons
-          pkgs.hicolor-icon-theme
-
-          kde-gtk-config breeze-gtk
-
-          qtvirtualkeyboard
-
-          pkgs.xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
-        ]
-
-        # Phonon audio backend
-        ++ lib.optional (cfg.phononBackend == "gstreamer") libsForQt5.phonon-backend-gstreamer
-        ++ lib.optional (cfg.phononBackend == "vlc") libsForQt5.phonon-backend-vlc
-
-        # Optional hardware support features
-        ++ lib.optionals config.hardware.bluetooth.enable [ bluedevil bluez-qt pkgs.openobex pkgs.obexftp ]
-        ++ lib.optional config.networking.networkmanager.enable plasma-nm
-        ++ lib.optional config.hardware.pulseaudio.enable plasma-pa
-        ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
-        ++ lib.optional config.powerManagement.enable powerdevil
-        ++ lib.optional config.services.colord.enable pkgs.colord-kde
-        ++ lib.optionals config.services.samba.enable [ kdenetwork-filesharing pkgs.samba ]
-        ++ lib.optional config.services.xserver.wacom.enable pkgs.wacomtablet;
+        pkgs.gnome.removePackagesByName
+          (with libsForQt5;
+          with plasma5; with kdeGear; with kdeFrameworks;
+          [
+            frameworkintegration
+            kactivities
+            kauth
+            kcmutils
+            kconfig
+            kconfigwidgets
+            kcoreaddons
+            kdoctools
+            kdbusaddons
+            kdeclarative
+            kded
+            kdesu
+            kdnssd
+            kemoticons
+            kfilemetadata
+            kglobalaccel
+            kguiaddons
+            kiconthemes
+            kidletime
+            kimageformats
+            kinit
+            kirigami2  # In system profile for SDDM theme. TODO: wrapper.
+            kio
+            kjobwidgets
+            knewstuff
+            knotifications
+            knotifyconfig
+            kpackage
+            kparts
+            kpeople
+            krunner
+            kservice
+            ktextwidgets
+            kwallet
+            kwallet-pam
+            kwalletmanager
+            kwayland
+            kwidgetsaddons
+            kxmlgui
+            kxmlrpcclient
+            plasma-framework
+            solid
+            sonnet
+            threadweaver
+
+            breeze-qt5
+            kactivitymanagerd
+            kde-cli-tools
+            kdecoration
+            kdeplasma-addons
+            kgamma5
+            khotkeys
+            kinfocenter
+            kmenuedit
+            kscreen
+            kscreenlocker
+            ksysguard
+            kwayland
+            kwin
+            kwrited
+            libkscreen
+            libksysguard
+            milou
+            plasma-browser-integration
+            plasma-integration
+            polkit-kde-agent
+            spectacle
+            systemsettings
+
+            plasma-desktop
+            plasma-workspace
+            plasma-workspace-wallpapers
+
+            dolphin
+            dolphin-plugins
+            ffmpegthumbs
+            kdegraphics-thumbnailers
+            khelpcenter
+            kio-extras
+            konsole
+            oxygen
+            print-manager
+
+            breeze-icons
+            pkgs.hicolor-icon-theme
+
+            kde-gtk-config breeze-gtk
+
+            qtvirtualkeyboard
+
+            pkgs.xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
+          ]
+
+          # Phonon audio backend
+          ++ lib.optional (cfg.phononBackend == "gstreamer") libsForQt5.phonon-backend-gstreamer
+          ++ lib.optional (cfg.phononBackend == "vlc") libsForQt5.phonon-backend-vlc
+
+          # Optional hardware support features
+          ++ lib.optionals config.hardware.bluetooth.enable [ bluedevil bluez-qt pkgs.openobex pkgs.obexftp ]
+          ++ lib.optional config.networking.networkmanager.enable plasma-nm
+          ++ lib.optional config.hardware.pulseaudio.enable plasma-pa
+          ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
+          ++ lib.optional config.powerManagement.enable powerdevil
+          ++ lib.optional config.services.colord.enable pkgs.colord-kde
+          ++ lib.optionals config.services.samba.enable [ kdenetwork-filesharing pkgs.samba ]
+          ++ lib.optional config.services.xserver.wacom.enable pkgs.wacomtablet)
+          config.environment.plasma5.excludePackages;
 
       environment.pathsToLink = [
         # FIXME: modules should link subdirs of `/share` rather than relying on this
