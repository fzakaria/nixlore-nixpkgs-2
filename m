From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] nixos/lib/utils: add `mkBootLoaderOptions`
Date: Sat, 22 Jul 2023 20:41:17 +0000
Message-ID: <244907.patch.e03a2aa569e5@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/e03a2aa569e5c9f64756054105ef2d53f5893577
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a helper to build bootloader options and avoid duplication.
---
 nixos/lib/make-bootloader-options.nix | 35 +++++++++++++++++++++++++++
 nixos/lib/utils.nix                   |  3 +++
 2 files changed, 38 insertions(+)
 create mode 100644 nixos/lib/make-bootloader-options.nix

diff --git a/nixos/lib/make-bootloader-options.nix b/nixos/lib/make-bootloader-options.nix
new file mode 100644
index 000000000000..ef542c382e54
--- /dev/null
+++ b/nixos/lib/make-bootloader-options.nix
@@ -0,0 +1,35 @@
+{ lib }:
+/* Build a bootloader set of options */
+let
+  inherit (lib) mkOption types mdDoc;
+
+  commonOptions = {
+      id = mkOption {
+        type = types.str;
+        description = mdDoc "Identifier of this external bootloader for metadata";
+        internal = true;
+      };
+
+      supportsInitrdSecrets = mkOption {
+        type = types.bool;
+        default = false;
+        internal = true;
+        description = mdDoc ''
+          When unsupported and initrd secrets are configured,
+          the system build will error out accordingly.
+        '';
+      };
+
+      installHook = mkOption {
+        type = types.package;
+        internal = true;
+        description = mdDoc ''
+          An final installation script to be executed at activation-time
+          to install this bootloader.
+
+          It will receive the top-level path as an argument.
+        '';
+      };
+  };
+in
+  bootloaderOptions: bootloaderOptions // commonOptions
diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 49ba2e5c8386..9b0976715e2d 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -234,4 +234,7 @@ rec {
       units = import ./systemd-network-units.nix { inherit lib systemdUtils; };
     };
   };
+
+  /* Build a bootloader set of options */
+  mkLoaderOption = import ./make-loader-options.nix { inherit lib; };
 }
