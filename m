From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/modemmanager: support additional FCC unlock scripts
Date: Wed, 30 Aug 2023 08:07:19 +0000
Message-ID: <252283.patch.8606f6c8e182@nixpkgs.nixlore.dev>
In-Reply-To: <252283@nixpkgs.nixlore.dev>
References: <252283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252283/commits/8606f6c8e182cb56e1c7c54fd6361f7ca1870be6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces a `networking.networkmanager.fccUnlockScripts`
option, which allows specifying additional, usually vendor-provided
unlock scripts.

networking.networkmanager.enableBundledFccUnlockScripts is refactored to
make use of the same mechanism internally.
---
 .../services/networking/networkmanager.nix    | 41 ++++++++++++++++---
 .../tools/networking/modemmanager/default.nix | 16 ++++++++
 2 files changed, 52 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index f41a0b015348e..04e43ba49e980 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -381,6 +381,27 @@ in
           for more details.
         '';
       };
+
+      fccUnlockScripts = mkOption {
+        type = types.listOf (types.submodule {
+          options = {
+            id = mkOption {
+              type = types.str;
+              description = lib.mdDoc "vid:pid of either the PCI or USB vendor and product ID";
+            };
+            path = mkOption {
+              type = types.path;
+              description = lib.mdDoc "Path to the unlock script";
+            };
+          };
+        });
+        default = [ ];
+        example = literalExpression ''[{ name = "03f0:4e1d"; script = "''${pkgs.modemmanager}/share/ModemManager/fcc-unlock.available.d/03f0:4e1d"; }]'';
+        description = lib.mdDoc ''
+          List of FCC unlock scripts to enable on the system, behaving as described in
+          https://modemmanager.org/docs/modemmanager/fcc-unlock/#integration-with-third-party-fcc-unlock-tools.
+        '';
+      };
     };
   };
 
@@ -425,11 +446,11 @@ in
         source = "${pkg}/lib/NetworkManager/${pkg.networkManagerPlugin}";
       })
       cfg.plugins)
-    // optionalAttrs cfg.enableBundledFccUnlockScripts
-      {
-        "ModemManager/fcc-unlock.d".source =
-          "${pkgs.modemmanager}/share/ModemManager/fcc-unlock.available.d/*";
-      }
+    // builtins.listToAttrs (map
+      (e: nameValuePair "ModemManager/fcc-unlock.d/${e.id}" {
+        source = e.path;
+      })
+      cfg.fccUnlockScripts)
     // optionalAttrs (cfg.appendNameservers != [ ] || cfg.insertNameservers != [ ])
       {
         "NetworkManager/dispatcher.d/02overridedns".source = overrideNameserversScript;
@@ -518,6 +539,16 @@ in
         ];
       }
 
+      # if cfg.enableBundledFccUnlockScripts is set, populate
+      # networking.networkmanager.fccUnlockScripts with the values from
+      # pkgs.modemmanager.passthru.fccUnlockScripts.
+      (mkIf cfg.enableBundledFccUnlockScripts {
+        networkmanager.fccUnlockScripts = lib.optionals cfg.enableBundledFccUnlockScripts
+          lib.mapAttrsToList
+          (id: path: { inherit id path; })
+          pkgs.modemmanager.passthru.fccUnlockScripts;
+      })
+
       (mkIf cfg.enableStrongSwan {
         networkmanager.plugins = [ pkgs.networkmanager_strongswan ];
       })
diff --git a/pkgs/tools/networking/modemmanager/default.nix b/pkgs/tools/networking/modemmanager/default.nix
index d66c277f1dacd..e9960f5494d3b 100644
--- a/pkgs/tools/networking/modemmanager/default.nix
+++ b/pkgs/tools/networking/modemmanager/default.nix
@@ -12,6 +12,7 @@
 , python3
 , libmbim
 , libqmi
+, modemmanager
 , systemd
 , bash-completion
 , meson
@@ -93,6 +94,21 @@ stdenv.mkDerivation rec {
   '';
   installCheckTarget = "check";
 
+  passthru = {
+    # provided FCC unlock scripts. Used by the NixOS module system to symlink
+    # to them from /etc/ModemManager/fcc-unlock.d/….
+    # Most of them actually symlink to a "common" unlock script
+    fccUnlockScripts = {
+      "03f0:4e1d" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/1199";
+      "105b:e0ab" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/105b";
+      "1199:9079" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/1199";
+      "1eac:1001" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/1eac";
+      "2c7c:030a" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/2c7c";
+      "413c:81a3" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/1199";
+      "413c:81a8" = "${modemmanager}/share/ModemManager/fcc-unlock.available.d/1199";
+    };
+  };
+
   meta = with lib; {
     description = "WWAN modem manager, part of NetworkManager";
     homepage = "https://www.freedesktop.org/wiki/Software/ModemManager/";
