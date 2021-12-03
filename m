From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/33] nixos/user-profiles.nix: Extract module
Date: Fri, 03 Dec 2021 16:06:43 +0000
Message-ID: <148456.patch.87724859d07b@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/87724859d07b45c35bb8e56dadc67c69eb9dbd3b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/user-profiles.nix | 25 +++++++++++++++++++++++++
 nixos/modules/config/users-groups.nix  | 15 ---------------
 nixos/modules/module-list.nix          |  1 +
 3 files changed, 26 insertions(+), 15 deletions(-)
 create mode 100644 nixos/modules/config/user-profiles.nix

diff --git a/nixos/modules/config/user-profiles.nix b/nixos/modules/config/user-profiles.nix
new file mode 100644
index 000000000000..db86debf8cd7
--- /dev/null
+++ b/nixos/modules/config/user-profiles.nix
@@ -0,0 +1,25 @@
+{ config, lib, pkgs, ... }:
+let
+  inherit (lib)
+    mapAttrs'
+    filterAttrs
+    ;
+in
+{
+  config = {
+    environment.etc = mapAttrs' (_: { packages, name, ... }: {
+      name = "profiles/per-user/${name}";
+      value.source = pkgs.buildEnv {
+        name = "user-environment";
+        paths = packages;
+        inherit (config.environment) pathsToLink extraOutputsToInstall;
+        inherit (config.system.path) ignoreCollisions postBuild;
+      };
+    }) (filterAttrs (_: u: u.packages != []) config.users.users);
+
+    environment.profiles = [
+      "$HOME/.nix-profile"
+      "/etc/profiles/per-user/$USER"
+    ];
+  };
+}
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 5cc5e30159ae..34fec8284979 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -594,21 +594,6 @@ in {
     # Install all the user shells
     environment.systemPackages = systemShells;
 
-    environment.etc = (mapAttrs' (_: { packages, name, ... }: {
-      name = "profiles/per-user/${name}";
-      value.source = pkgs.buildEnv {
-        name = "user-environment";
-        paths = packages;
-        inherit (config.environment) pathsToLink extraOutputsToInstall;
-        inherit (config.system.path) ignoreCollisions postBuild;
-      };
-    }) (filterAttrs (_: u: u.packages != []) cfg.users));
-
-    environment.profiles = [
-      "$HOME/.nix-profile"
-      "/etc/profiles/per-user/$USER"
-    ];
-
     assertions = [
       { assertion = !cfg.enforceIdUniqueness || (uidsAreUnique && gidsAreUnique);
         message = "UIDs and GIDs must be unique!";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e1877b71575a..c9f6e685bfc2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -35,6 +35,7 @@
   ./config/system-path.nix
   ./config/terminfo.nix
   ./config/unix-odbc-drivers.nix
+  ./config/user-profiles.nix
   ./config/users-groups.nix
   ./config/vte.nix
   ./config/zram.nix
