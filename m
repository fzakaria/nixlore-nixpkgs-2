From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboot: Add `netboot_gnome` and `netboot_plasma5`
Date: Sun, 12 Dec 2021 03:26:32 +0000
Message-ID: <150363.patch.2fbcff7142b3@nixpkgs.nixlore.dev>
In-Reply-To: <150363@nixpkgs.nixlore.dev>
References: <150363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150363/commits/2fbcff7142b3ea70232abef7b12d5b73e7ae36c2
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cd-dvd/installation-cd-graphical-base.nix | 54 ++-----------------
 .../installation-cd-graphical-gnome.nix       | 37 +++----------
 .../installation-cd-graphical-plasma5.nix     | 48 +++--------------
 .../netboot/netboot-graphical-gnome.nix       | 12 +++++
 .../netboot/netboot-graphical-plasma5.nix     | 12 +++++
 nixos/modules/profiles/graphical-base.nix     | 48 +++++++++++++++++
 nixos/modules/profiles/graphical-gnome.nix    | 29 ++++++++++
 nixos/modules/profiles/graphical-plasma5.nix  | 40 ++++++++++++++
 nixos/release.nix                             | 10 ++++
 9 files changed, 168 insertions(+), 122 deletions(-)
 create mode 100644 nixos/modules/installer/netboot/netboot-graphical-gnome.nix
 create mode 100644 nixos/modules/installer/netboot/netboot-graphical-plasma5.nix
 create mode 100644 nixos/modules/profiles/graphical-base.nix
 create mode 100644 nixos/modules/profiles/graphical-gnome.nix
 create mode 100644 nixos/modules/profiles/graphical-plasma5.nix

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index fa19daf13280..fde6b7bc42f0 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -1,56 +1,12 @@
 # This module contains the basic configuration for building a graphical NixOS
 # installation CD.
 
-{ lib, pkgs, ... }:
-
-with lib;
+{ ... }:
 
 {
-  imports = [ ./installation-cd-base.nix ];
-
-  # Whitelist wheel users to do anything
-  # This is useful for things like pkexec
-  #
-  # WARNING: this is dangerous for systems
-  # outside the installation-cd and shouldn't
-  # be used anywhere else.
-  security.polkit.extraConfig = ''
-    polkit.addRule(function(action, subject) {
-      if (subject.isInGroup("wheel")) {
-        return polkit.Result.YES;
-      }
-    });
-  '';
-
-  services.xserver.enable = true;
-
-  # Provide networkmanager for easy wireless configuration.
-  networking.networkmanager.enable = true;
-  networking.wireless.enable = mkForce false;
-
-  # KDE complains if power management is disabled (to be precise, if
-  # there is no power management backend such as upower).
-  powerManagement.enable = true;
-
-  # Enable sound in graphical iso's.
-  hardware.pulseaudio.enable = true;
-
-  environment.systemPackages = [
-    # Include gparted for partitioning disks.
-    pkgs.gparted
-
-    # Include some editors.
-    pkgs.vim
-    pkgs.bvi # binary editor
-    pkgs.joe
-
-    # Include some version control tools.
-    pkgs.git
-
-    # Firefox for reading the manual.
-    pkgs.firefox
-
-    pkgs.glxinfo
-  ];
+  imports =
+    [ ./installation-cd-base.nix
 
+      ../../profiles/graphical-base.nix
+    ];
 }
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
index 12ad8a4ae004..58f07593ab24 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-gnome.nix
@@ -1,38 +1,13 @@
 # This module defines a NixOS installation CD that contains GNOME.
 
-{ lib, ... }:
-
-with lib;
+{ ... }:
 
 {
-  imports = [ ./installation-cd-graphical-base.nix ];
-
-  isoImage.edition = "gnome";
+  imports =
+    [ ./installation-cd-graphical-base.nix
 
-  services.xserver.desktopManager.gnome = {
-    # Add firefox to favorite-apps
-    favoriteAppsOverride = ''
-      [org.gnome.shell]
-      favorite-apps=[ 'firefox.desktop', 'org.gnome.Geary.desktop', 'org.gnome.Calendar.desktop', 'org.gnome.Music.desktop', 'org.gnome.Photos.desktop', 'org.gnome.Nautilus.desktop' ]
-    '';
-    enable = true;
-  };
-
-  services.xserver.displayManager = {
-    gdm = {
-      enable = true;
-      # autoSuspend makes the machine automatically suspend after inactivity.
-      # It's possible someone could/try to ssh'd into the machine and obviously
-      # have issues because it's inactive.
-      # See:
-      # * https://github.com/NixOS/nixpkgs/pull/63790
-      # * https://gitlab.gnome.org/GNOME/gnome-control-center/issues/22
-      autoSuspend = false;
-    };
-    autoLogin = {
-      enable = true;
-      user = "nixos";
-    };
-  };
+      ../../profiles/graphical-gnome.nix
+    ];
 
+  isoImage.edition = "gnome";
 }
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
index 098c2b2870b0..81dd5b5857d0 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
@@ -1,50 +1,14 @@
 # This module defines a NixOS installation CD that contains X11 and
 # Plasma 5.
 
-{ config, lib, pkgs, ... }:
-
-with lib;
+{ ... }:
 
 {
-  imports = [ ./installation-cd-graphical-base.nix ];
-
-  isoImage.edition = "plasma5";
-
-  services.xserver = {
-    desktopManager.plasma5 = {
-      enable = true;
-    };
-
-    # Automatically login as nixos.
-    displayManager = {
-      sddm.enable = true;
-      autoLogin = {
-        enable = true;
-        user = "nixos";
-      };
-    };
-  };
-
-  environment.systemPackages = with pkgs; [
-    # Graphical text editor
-    kate
-  ];
+  imports =
+    [ ./installation-cd-graphical-base.nix
 
-  system.activationScripts.installerDesktop = let
-
-    # Comes from documentation.nix when xserver and nixos.enable are true.
-    manualDesktopFile = "/run/current-system/sw/share/applications/nixos-manual.desktop";
-
-    homeDir = "/home/nixos/";
-    desktopDir = homeDir + "Desktop/";
-
-  in ''
-    mkdir -p ${desktopDir}
-    chown nixos ${homeDir} ${desktopDir}
-
-    ln -sfT ${manualDesktopFile} ${desktopDir + "nixos-manual.desktop"}
-    ln -sfT ${pkgs.gparted}/share/applications/gparted.desktop ${desktopDir + "gparted.desktop"}
-    ln -sfT ${pkgs.konsole}/share/applications/org.kde.konsole.desktop ${desktopDir + "org.kde.konsole.desktop"}
-  '';
+      ../../profiles/graphical-plasma5.nix
+    ];
 
+  isoImage.edition = "plasma5";
 }
diff --git a/nixos/modules/installer/netboot/netboot-graphical-gnome.nix b/nixos/modules/installer/netboot/netboot-graphical-gnome.nix
new file mode 100644
index 000000000000..1b260b697755
--- /dev/null
+++ b/nixos/modules/installer/netboot/netboot-graphical-gnome.nix
@@ -0,0 +1,12 @@
+# This module defines a netboot environment that contains GNOME.
+
+{ ... }:
+
+{
+  imports =
+    [ ./netboot-base.nix
+
+      ../../profiles/graphical-base.nix
+      ../../profiles/graphical-gnome.nix
+    ];
+}
diff --git a/nixos/modules/installer/netboot/netboot-graphical-plasma5.nix b/nixos/modules/installer/netboot/netboot-graphical-plasma5.nix
new file mode 100644
index 000000000000..9420cf7d2451
--- /dev/null
+++ b/nixos/modules/installer/netboot/netboot-graphical-plasma5.nix
@@ -0,0 +1,12 @@
+# This module defines a netboot environment that contains Plasma 5.
+
+{ ... }:
+
+{
+  imports =
+    [ ./netboot-base.nix
+
+      ../../profiles/graphical-base.nix
+      ../../profiles/graphical-plasma5.nix
+    ];
+}
diff --git a/nixos/modules/profiles/graphical-base.nix b/nixos/modules/profiles/graphical-base.nix
new file mode 100644
index 000000000000..372e5a5e5511
--- /dev/null
+++ b/nixos/modules/profiles/graphical-base.nix
@@ -0,0 +1,48 @@
+{ lib, pkgs, ... }:
+
+{
+  # Whitelist wheel users to do anything
+  # This is useful for things like pkexec
+  #
+  # WARNING: this is dangerous for systems
+  # outside the installation-cd and shouldn't
+  # be used anywhere else.
+  security.polkit.extraConfig = ''
+    polkit.addRule(function(action, subject) {
+      if (subject.isInGroup("wheel")) {
+        return polkit.Result.YES;
+      }
+    });
+  '';
+
+  services.xserver.enable = true;
+
+  # Provide networkmanager for easy wireless configuration.
+  networking.networkmanager.enable = true;
+  networking.wireless.enable = lib.mkForce false;
+
+  # KDE complains if power management is disabled (to be precise, if
+  # there is no power management backend such as upower).
+  powerManagement.enable = true;
+
+  # Enable sound in graphical iso's.
+  hardware.pulseaudio.enable = true;
+
+  environment.systemPackages = [
+    # Include gparted for partitioning disks.
+    pkgs.gparted
+
+    # Include some editors.
+    pkgs.vim
+    pkgs.bvi # binary editor
+    pkgs.joe
+
+    # Include some version control tools.
+    pkgs.git
+
+    # Firefox for reading the manual.
+    pkgs.firefox
+
+    pkgs.glxinfo
+  ];
+}
diff --git a/nixos/modules/profiles/graphical-gnome.nix b/nixos/modules/profiles/graphical-gnome.nix
new file mode 100644
index 000000000000..50999d0db624
--- /dev/null
+++ b/nixos/modules/profiles/graphical-gnome.nix
@@ -0,0 +1,29 @@
+{ ... }:
+
+{
+  services.xserver.desktopManager.gnome = {
+    # Add firefox to favorite-apps
+    favoriteAppsOverride = ''
+      [org.gnome.shell]
+      favorite-apps=[ 'firefox.desktop', 'org.gnome.Geary.desktop', 'org.gnome.Calendar.desktop', 'org.gnome.Music.desktop', 'org.gnome.Photos.desktop', 'org.gnome.Nautilus.desktop' ]
+    '';
+    enable = true;
+  };
+
+  services.xserver.displayManager = {
+    gdm = {
+      enable = true;
+      # autoSuspend makes the machine automatically suspend after inactivity.
+      # It's possible someone could/try to ssh'd into the machine and obviously
+      # have issues because it's inactive.
+      # See:
+      # * https://github.com/NixOS/nixpkgs/pull/63790
+      # * https://gitlab.gnome.org/GNOME/gnome-control-center/issues/22
+      autoSuspend = false;
+    };
+    autoLogin = {
+      enable = true;
+      user = "nixos";
+    };
+  };
+}
diff --git a/nixos/modules/profiles/graphical-plasma5.nix b/nixos/modules/profiles/graphical-plasma5.nix
new file mode 100644
index 000000000000..b107e49b5509
--- /dev/null
+++ b/nixos/modules/profiles/graphical-plasma5.nix
@@ -0,0 +1,40 @@
+{ pkgs, ... }:
+
+{
+  services.xserver = {
+    desktopManager.plasma5 = {
+      enable = true;
+    };
+
+    # Automatically login as nixos.
+    displayManager = {
+      sddm.enable = true;
+      autoLogin = {
+        enable = true;
+        user = "nixos";
+      };
+    };
+  };
+
+  environment.systemPackages = with pkgs; [
+    # Graphical text editor
+    kate
+  ];
+
+  system.activationScripts.installerDesktop = let
+
+    # Comes from documentation.nix when xserver and nixos.enable are true.
+    manualDesktopFile = "/run/current-system/sw/share/applications/nixos-manual.desktop";
+
+    homeDir = "/home/nixos/";
+    desktopDir = homeDir + "Desktop/";
+
+  in ''
+    mkdir -p ${desktopDir}
+    chown nixos ${homeDir} ${desktopDir}
+
+    ln -sfT ${manualDesktopFile} ${desktopDir + "nixos-manual.desktop"}
+    ln -sfT ${pkgs.gparted}/share/applications/gparted.desktop ${desktopDir + "gparted.desktop"}
+    ln -sfT ${pkgs.konsole}/share/applications/org.kde.konsole.desktop ${desktopDir + "org.kde.konsole.desktop"}
+  '';
+}
diff --git a/nixos/release.nix b/nixos/release.nix
index 6b7564a9b972..38ef4e87571c 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -143,6 +143,16 @@ in rec {
     inherit system;
   });
 
+  netboot_plasma5 = forMatchingSystems supportedSystems (system: makeNetboot {
+    module = ./modules/installer/netboot/netboot-graphical-plasma5.nix;
+    inherit system;
+  });
+
+  netboot_gnome = forMatchingSystems supportedSystems (system: makeNetboot {
+    module = ./modules/installer/netboot/netboot-graphical-gnome.nix;
+    inherit system;
+  });
+
   iso_minimal = forAllSystems (system: makeIso {
     module = ./modules/installer/cd-dvd/installation-cd-minimal.nix;
     type = "minimal";
