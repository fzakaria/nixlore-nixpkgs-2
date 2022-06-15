From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/preloadLibraries: init
Date: Wed, 15 Jun 2022 19:02:08 +0000
Message-ID: <177788.patch.73003e286052@nixpkgs.nixlore.dev>
In-Reply-To: <177788@nixpkgs.nixlore.dev>
References: <177788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177788/commits/73003e286052063ec278d8571082ea0444e9bddf
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow for the generation of /etc/ld-nix.so.preload

Should allow for NixOS upgrades which include a glibc update
to avoid symbol issues from the previous system's libc.
---
 nixos/modules/system/activation/top-level.nix | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 84f560691fc4..a4c5d5f1c306 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -341,6 +341,28 @@ in
       '';
     };
 
+    system.preloadLibraries = {
+      enable = lib.mkEnableOption "Whether to generate a /etc/ld-nix.so.preload";
+
+      libraries = mkOption {
+        type = types.listOf types.path;
+        default = [ "${lib.getLib pkgs.glibc}/lib/libc.so.6" ];
+        defaultText = literalExpression ''
+          [ "''${lib.getLib pkgs.glibc}/lib/libc.so.6" ];
+        '';
+        description = ''
+          List of .so paths to be preloaded by glibc.
+          These shared libraries will be loaded before others, see ld.so(8) for more details.
+
+          The main use case for this is to preload new versions of glibc when upgrading a
+          NixOS system. This way, the newer binaries which are linked against a newer version
+          of glibc will be able to load the correct libc symbols.
+
+          Warning: this change affects all binaries on a system, care should be give as to what libraries
+          should be included in this list.
+        '';
+      };
+    };
   };
 
 
@@ -355,6 +377,11 @@ in
 
     system.build.toplevel = system;
 
+    environment.etc."ld-nix.so.preload" = lib.mkIf config.system.preloadLibraries.enable {
+      enable = true;
+      text = lib.concatStringsSep " " config.system.preloadLibraries.libraries;
+    };
+
   };
 
   # uses extendModules to generate a type
