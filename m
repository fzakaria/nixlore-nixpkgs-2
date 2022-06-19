From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wireless: replace environmentFile with environmentFiles
Date: Sun, 19 Jun 2022 04:23:41 +0000
Message-ID: <178202.patch.ff47ad2f32ad@nixpkgs.nixlore.dev>
In-Reply-To: <178202@nixpkgs.nixlore.dev>
References: <178202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178202/commits/ff47ad2f32ad5650f186192852ee468dc498cce3
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to modularize wifi configs, by allowing multiple
environment files. Each network can have its own environment file, defined in
a separate NixOS module.

I considered adding a 'networking.wireless.networks.*.environmentFile' option,
but this would be somewhat confusing because the variables in each environment
file are global, not available to only a certain network.

The environmentFile option is deprecated, with a warning message.
---
 .../from_md/release-notes/rl-2211.section.xml | 10 ++++++++
 .../manual/release-notes/rl-2211.section.md   |  3 +++
 .../services/networking/wpa_supplicant.nix    | 24 +++++++++++++++----
 nixos/tests/wpa_supplicant.nix                |  4 ++--
 4 files changed, 35 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 958000687810..3ae1c5ca1cc1 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -145,6 +145,16 @@
           and require manual remediation.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The <literal>networking.wireless.environmentFile</literal>
+          option is deprecated and replaced with
+          <literal>networking.wireless.environmentFiles</literal>, which
+          allows multiple environment files to be configured.
+          Configurations using the deprecated option will print a
+          warning when rebuilt.
+        </para>
+      </listitem>
       <listitem>
         <para>
           memtest86+ was updated from 5.00-coreboot-002 to 6.00-beta2.
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 1a14885ed8c3..e549effd7f97 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -58,6 +58,9 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - Matrix Synapse now requires entries in the `state_group_edges` table to be unique, in order to prevent accidentally introducing duplicate information (for example, because a database backup was restored multiple times). If your Synapse database already has duplicate rows in this table, this could fail with an error and require manual remediation.
 
+- The `networking.wireless.environmentFile` option is deprecated and replaced with `networking.wireless.environmentFiles`, which allows multiple environment files to be configured.
+  Configurations using the deprecated option will print a warning when rebuilt.
+
 - memtest86+ was updated from 5.00-coreboot-002 to 6.00-beta2. It is now the upstream version from https://www.memtest.org/, as coreboot's fork is no longer available.
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index c2e1d37e28bf..b75579269f63 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -109,8 +109,7 @@ let
       path = [ package ];
       serviceConfig.RuntimeDirectory = "wpa_supplicant";
       serviceConfig.RuntimeDirectoryMode = "700";
-      serviceConfig.EnvironmentFile = mkIf (cfg.environmentFile != null)
-        (builtins.toString cfg.environmentFile);
+      serviceConfig.EnvironmentFile = map builtins.toString cfg.environmentFiles;
 
       script =
       ''
@@ -221,9 +220,18 @@ in {
       environmentFile = mkOption {
         type = types.nullOr types.path;
         default = null;
-        example = "/run/secrets/wireless.env";
         description = ''
-          File consisting of lines of the form <literal>varname=value</literal>
+          Deprecated, use
+          <literal>networking.wireless.environmentFiles</literal> instead.
+        '';
+      };
+
+      environmentFiles = mkOption {
+        type = types.listOf types.path;
+        default = [];
+        example = [ "/run/secrets/wireless.env" ];
+        description = ''
+          Files consisting of lines of the form <literal>varname=value</literal>
           to define variables for the wireless configuration.
 
           See section "EnvironmentFile=" in <citerefentry>
@@ -513,6 +521,14 @@ in {
       }
     ];
 
+    warnings = optional (cfg.environmentFile != null) ''
+      The option networking.wireless.environmentFile is deprecated, please use
+      networking.wireless.environmentFiles instead.
+    '';
+
+    networking.wireless.environmentFiles = mkIf (cfg.environmentFile != null)
+        (singleton cfg.environmentFile);
+
     hardware.wirelessRegulatoryDatabase = true;
 
     environment.systemPackages = [ package ];
diff --git a/nixos/tests/wpa_supplicant.nix b/nixos/tests/wpa_supplicant.nix
index a05a79e8367d..1dd1d20a38c2 100644
--- a/nixos/tests/wpa_supplicant.nix
+++ b/nixos/tests/wpa_supplicant.nix
@@ -51,12 +51,12 @@ import ./make-test-python.nix ({ pkgs, lib, ...}:
       };
 
       # secrets
-      environmentFile = pkgs.writeText "wpa-secrets" ''
+      environmentFiles = lib.singleton (pkgs.writeText "wpa-secrets" ''
         PSK_NIXOS_TEST="reproducibility"
         PSK_VALID="S0m3BadP4ssw0rd";
         # taken from https://github.com/minimaxir/big-list-of-naughty-strings
         PSK_SPECIAL=",./;'[]\-= <>?:\"{}|_+ !@#$%^\&*()`~";
-      '';
+      '');
     };
 
   };
