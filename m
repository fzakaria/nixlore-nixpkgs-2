From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: Attempt to upgrade the drivers with a minimal rebuild impact
Date: Fri, 16 Oct 2020 11:27:11 +0000
Message-ID: <100712.patch.5a262680e640@nixpkgs.nixlore.dev>
In-Reply-To: <100712@nixpkgs.nixlore.dev>
References: <100712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100712/commits/5a262680e640403ec1f433a7679af377f4bac9b8
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/opengl.nix | 4 ++--
 pkgs/top-level/aliases.nix        | 1 -
 pkgs/top-level/all-packages.nix   | 9 +++++++++
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index 061528f4b1b5..239be475fc9b 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -150,8 +150,8 @@ in
     environment.sessionVariables.LD_LIBRARY_PATH = mkIf cfg.setLdLibraryPath
       ([ "/run/opengl-driver/lib" ] ++ optional cfg.driSupport32Bit "/run/opengl-driver-32/lib");
 
-    hardware.opengl.package = mkDefault pkgs.mesa.drivers;
-    hardware.opengl.package32 = mkDefault pkgs.pkgsi686Linux.mesa.drivers;
+    hardware.opengl.package = mkDefault pkgs.mesa_drivers;
+    hardware.opengl.package32 = mkDefault pkgs.pkgsi686Linux.mesa_drivers;
 
     boot.extraModulePackages = optional (elem "virtualbox" videoDrivers) kernelPackages.virtualboxGuestAdditions;
   };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f8228f457012..17fcf8dc1561 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -318,7 +318,6 @@ mapAliases ({
   # gcsecurity bussiness is done: https://www.theregister.co.uk/2018/02/08/bruce_perens_grsecurity_anti_slapp/
   # floating point textures patents are expired,
   # so package reduced to alias
-  mesa_drivers = mesa.drivers;
   mesos = throw "mesos has been removed from nixpkgs, as it's unmaintained"; # added 2020-08-15
   midoriWrapper = midori; # added 2015-01
   mist = throw "mist has been removed as the upstream project has been abandoned, see https://github.com/ethereum/mist#mist-browser-deprecated"; # added 2020-08-15
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afa640a9f3fd..75420bb84327 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14677,6 +14677,15 @@ in
     inherit (darwin.apple_sdk.libs) Xplugin;
   };
 
+  # mesa_drivers is only for hardware.opengl.package!:
+  mesa_drivers = (mesa.overrideAttrs (oldAttrs: rec {
+    version = "20.2.2";
+    src = fetchurl {
+      url = "https://mesa.freedesktop.org/archive/mesa-${version}.tar.xz";
+      sha256 = "0qdqi767vshclnfg9drlsmp2pa17hi7y0172s064jwfgj08fp4qz";
+    };
+  })).drivers;
+
   mesa_glu =  callPackage ../development/libraries/mesa-glu {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
