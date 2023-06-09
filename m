From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/sane: allow to enable backends, which are disabled by default
Date: Fri, 09 Jun 2023 15:56:50 +0000
Message-ID: <236869.patch.7972d8fdc67a@nixpkgs.nixlore.dev>
In-Reply-To: <236869@nixpkgs.nixlore.dev>
References: <236869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236869/commits/7972d8fdc67a019d16a317598e3b261a0285f332
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the same approach as the existing one for disabling backends and add
an assertion, which ensures the configuration doesn't attempt to disable
and enable a backend at the same time.
---
 nixos/modules/services/hardware/sane.nix   | 12 +++++++++++-
 pkgs/applications/graphics/sane/config.nix | 22 ++++++++++++++++++----
 2 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index 2cac2e8e8bb4..10801ea771e2 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -33,7 +33,7 @@ let
   };
 
   backends = [ pkg netConf ] ++ optional config.services.saned.enable sanedConf ++ config.hardware.sane.extraBackends;
-  saneConfig = pkgs.mkSaneConfig { paths = backends; inherit (config.hardware.sane) disabledDefaultBackends; };
+  saneConfig = pkgs.mkSaneConfig { paths = backends; inherit (config.hardware.sane) disabledDefaultBackends enabledDefaultBackends; };
 
   enabled = config.hardware.sane.enable || config.services.saned.enable;
 
@@ -88,6 +88,16 @@ in
       '';
     };
 
+    hardware.sane.enabledDefaultBackends = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = [ "plustek_pp" ];
+      description = lib.mdDoc ''
+        Names of backends which are disabled by default but should be enabled.
+        See `$SANE_CONFIG_DIR/dll.conf` for the list of possible names.
+      '';
+    };
+
     hardware.sane.configDir = mkOption {
       type = types.str;
       internal = true;
diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
index a27a40226644..0d268b4d426b 100644
--- a/pkgs/applications/graphics/sane/config.nix
+++ b/pkgs/applications/graphics/sane/config.nix
@@ -1,6 +1,6 @@
 { lib, stdenv }:
 
-{ paths, disabledDefaultBackends ? [] }:
+{ paths, disabledDefaultBackends ? [], enabledDefaultBackends ? [] }:
 
 with lib;
 let
@@ -29,18 +29,31 @@ installSanePath = path: ''
       fi
     '';
     # don't use `substituteInPlace`, since it struggles to escape patterns like '${backend}[[:cntrl:]]'
-    # or '${backend}[$"\n"]' which is required here, since otherwise partial matches might disable
+    # or '${backend}[$"\n"]' which is required here, since otherwise partial matches might disable/enable
     # other backends as well (e.g. `ricoh` vs `ricoh2`)
     disableBackend = backend: ''
       grep -q -E '^#?${backend}$' $out/etc/sane.d/dll.conf || { echo '"${backend}" is not a default plugin in $SANE_CONFIG_DIR/dll.conf that could be disabled'; exit 1; }
       sed -i 's/^${backend}$/#${backend} # disabled by NixOS config/g' $out/etc/sane.d/dll.conf
     '';
+    enableBackend = backend: ''
+      grep -q -E '^#?${backend}$' $out/etc/sane.d/dll.conf || { echo '"${backend}" is not a plugin in $SANE_CONFIG_DIR/dll.conf that could be enabled'; exit 1; }
+      sed -i 's/^#${backend}$/${backend} # enabled by NixOS config/g' $out/etc/sane.d/dll.conf
+    '';
 in
 stdenv.mkDerivation {
   name = "sane-config";
   dontUnpack = true;
 
-  installPhase = ''
+  installPhase =
+    assert lib.assertMsg (
+      lib.lists.mutuallyExclusive disabledDefaultBackends enabledDefaultBackends
+    ) ( ''
+      A backend can't be enabled and disabled at the same time: ${
+      lib.strings.concatStringsSep ", " (lib.lists.intersectLists disabledDefaultBackends enabledDefaultBackends)}.
+      See: `enabledDefaultBackends`/`disabledDefaultBackends in `hardware.sane`.
+      ''
+    );
+  ''
     function symlink () {
       local target=$1 linkname=$2
       if [ -e "$linkname" ]; then
@@ -52,5 +65,6 @@ stdenv.mkDerivation {
     mkdir -p $out/etc/sane.d $out/etc/sane.d/dll.d $out/lib/sane
   ''
   + (concatMapStrings installSanePath paths)
-  + (concatMapStrings disableBackend disabledDefaultBackends);
+  + (concatMapStrings disableBackend disabledDefaultBackends)
+  + (concatMapStrings enableBackend enabledDefaultBackends);
 }
