From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux/generic: teach buildLinux some version magic
Date: Mon, 01 Nov 2021 10:31:41 +0000
Message-ID: <144097.patch.97653e5bbac5@nixpkgs.nixlore.dev>
In-Reply-To: <144097@nixpkgs.nixlore.dev>
References: <144097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144097/commits/97653e5bbac5c274fd11129c91649c48666820f5
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/kernel.nix                            | 4 ++--
 pkgs/os-specific/linux/kernel/generic.nix | 8 ++++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/kernel.nix b/lib/kernel.nix
index d379c410bda6..8df5cf0ef228 100644
--- a/lib/kernel.nix
+++ b/lib/kernel.nix
@@ -25,7 +25,7 @@ with lib;
 
   # Normalize kernel versions as appropriate for modDirVersion
   versionToModDir = version:
-    let parts = splitVersion version;
+    let parts = splitString "." version;
     in
       if length parts >= 3
       then version
@@ -37,6 +37,6 @@ with lib;
           postfix = builtins.concatStringsSep "-" (builtins.tail rem);
         in builtins.concatStringsSep "." [ maj min "0" ]
           + (if postfix != "" then "-${postfix}" else "")
-      else throw "versionToModDir: ${version} invalid";
+      else throw "versionToModDir: don't know how to normalize version: ${version}";
 
 }
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 7f2a97d868ed..696b1b51c9e5 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -28,7 +28,8 @@
  structuredExtraConfig ? {}
 
 , # The version number used for the module directory
-  modDirVersion ? version
+  # needs to be x.y.z, will automatically add .0 if needed
+  modDirVersion ? lib.kernel.versionToModDir version
 
 , # An attribute set whose attributes express the availability of
   # certain features in this kernel.  E.g. `{iwlwifi = true;}'
@@ -181,7 +182,10 @@ let
   }; # end of configfile derivation
 
   kernel = (callPackage ./manual-config.nix { inherit buildPackages;  }) {
-    inherit version modDirVersion src kernelPatches randstructSeed lib stdenv extraMakeFlags extraMeta configfile;
+    inherit version modDirVersion src kernelPatches randstructSeed lib stdenv extraMakeFlags configfile;
+
+    # branchVersion needs to be x.y
+    extraMeta = { branch = lib.versions.majorMinor version; } // extraMeta;
 
     config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
   };
