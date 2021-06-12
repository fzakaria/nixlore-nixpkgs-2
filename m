From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages: make the package set extensible
Date: Sat, 12 Jun 2021 15:15:03 +0000
Message-ID: <126675.patch.049712cbfd11@nixpkgs.nixlore.dev>
In-Reply-To: <126675@nixpkgs.nixlore.dev>
References: <126675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126675/commits/049712cbfd1189a16b55dccc74189c00a7f54168
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change we gain the ability to create a kodiPackages set for a
given kodi instance that can be extended in user configurations.

Downstream consumers can now declare an overlay to add another package
(or change a dependency like so):

```nix
{
  nixpkgs.overlays = [
    (self: super: {
      kodiPackages = super.kodiPackages.extend (kself: ksuper: {
      	somePackage = ksuper.override {
          someFeatureFlag = true;
	};
      });
    })
  ];
}
```

The `kodePackages` attribute is equivalent to the previous package set
for the kodi package. The other package sets for kodi did previosly
exist but weren't accessible to users. They only ever surfaced through
the `withPackages` function.
---
 pkgs/applications/video/kodi/default.nix |  8 ++++----
 pkgs/top-level/all-packages.nix          | 16 +++++++++++++++-
 pkgs/top-level/kodi-packages.nix         | 10 +++-------
 3 files changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
index 3f382efff11b..d6d13ce871d5 100644
--- a/pkgs/applications/video/kodi/default.nix
+++ b/pkgs/applications/video/kodi/default.nix
@@ -1,11 +1,11 @@
-{ callPackage, ... } @ args:
+{ lib, callPackage, kodiPackages, ... } @ args:
 let
-  unwrapped = callPackage ./unwrapped.nix (removeAttrs args [ "callPackage" ]);
-  kodiPackages = callPackage ../../../top-level/kodi-packages.nix { kodi = unwrapped; };
+  unwrapped = callPackage ./unwrapped.nix (removeAttrs args [ "callPackage" "kodiPackages" ]);
 in
   unwrapped.overrideAttrs (oldAttrs: {
     passthru = oldAttrs.passthru // {
-      packages = kodiPackages;
+      # avoid going in an inifite loop between kodi.packages -> kodiPackages.kodi -> ...
+      packages = lib.dontRecurseIntoAttrs kodiPackages;
       withPackages = func: callPackage ./wrapper.nix {
         kodi = unwrapped;
         addons = kodiPackages.requiredKodiAddons (func kodiPackages);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34e5d3ab0ba3..d5a01e475700 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27665,22 +27665,36 @@ in
     gtk = gtk2;
   };
 
-  kodiPackages = recurseIntoAttrs (kodi.packages);
+  kodiPackagesFor = kodi:
+    let fun = callPackage ./kodi-packages.nix { }; in
+    recurseIntoAttrs (lib.makeExtensible (self: with self; {
+      inherit kodi;
+      callPackage = newScope self;
+    } // (fun self)));
+
+  kodiPackages = kodi.packages;
 
   kodi = callPackage ../applications/video/kodi {
     jre_headless = jdk11_headless;
   };
 
+
   kodi-wayland = callPackage ../applications/video/kodi {
     jre_headless = jdk11_headless;
     waylandSupport = true;
+    kodiPackages = kodiWaylandPackages;
   };
 
+  kodiWaylandPackages = kodiPackagesFor kodi-wayland;
+
   kodi-gbm = callPackage ../applications/video/kodi {
     jre_headless = jdk11_headless;
     gbmSupport = true;
+    kodiPackages = kodiGbmPackages;
   };
 
+  kodiGbmPackages = kodiPackagesFor kodi-gbm;
+
   kodi-cli = callPackage ../tools/misc/kodi-cli { };
 
   kodi-retroarch-advanced-launchers =
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index f9bf8dc87061..c18abffb6cff 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -1,16 +1,12 @@
-{ lib, newScope, kodi }:
+{ lib }:
 
 with lib;
 
-let self = rec {
+self: with self; {
 
   addonDir = "/share/kodi/addons";
   rel = "Matrix";
 
-  callPackage = newScope self;
-
-  inherit kodi;
-
   # Convert derivation to a kodi module. Stolen from ../../../top-level/python-packages.nix
   toKodiAddon = drv: drv.overrideAttrs (oldAttrs: {
     # Use passthru in order to prevent rebuilds when possible.
@@ -126,4 +122,4 @@ let self = rec {
 
   urllib3 = callPackage ../applications/video/kodi-packages/urllib3 { };
 
-}; in self
+}
