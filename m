From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/iwd: add networks option
Date: Thu, 17 Nov 2022 12:37:54 +0000
Message-ID: <201625.patch.66a919e5135e@nixpkgs.nixlore.dev>
In-Reply-To: <201625@nixpkgs.nixlore.dev>
References: <201625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201625/commits/66a919e5135e1d5641bf54374fbdfc5e7b1d2802
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |   3 +
 nixos/modules/services/networking/iwd.nix     | 141 ++++++++++++++++--
 2 files changed, 134 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 768e3c54ae1b..ac468ba77e0a 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -241,6 +241,9 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
   The `nimPackages` and `nim2Packages` sets have been removed.
   See https://nixos.org/manual/nixpkgs/unstable#nim for more information.
 
+- `iwd` wireless daemon now supports managing networks declaratively through
+  [networking.wireless.iwd.networks](#opt-networking.wireless.iwd.networks).
+
 - [Portunus](https://github.com/majewsky/portunus) has been updated to major version 2.
   This version of Portunus supports strong password hashes, but the legacy hash SHA-256 is also still supported to ensure a smooth migration of existing user accounts.
   After upgrading, follow the instructions on the [upstream release notes](https://github.com/majewsky/portunus/releases/tag/v2.0.0) to upgrade all user accounts to strong password hashes.
diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
index d46c1a69a619..46b0275ec834 100644
--- a/nixos/modules/services/networking/iwd.nix
+++ b/nixos/modules/services/networking/iwd.nix
@@ -13,6 +13,42 @@ let
     General.UseDefaultInterface = with config.networking.networkmanager; (enable && (wifi.backend == "iwd"));
   };
   configFile = ini.generate "main.conf" (recursiveUpdate defaults cfg.settings);
+  encodeFileName = pkgs.writeScript "encode" ''
+    #! ${pkgs.runtimeShell} -e
+    echo "=$(printf "$1" | ${pkgs.unixtools.xxd}/bin/xxd -pu)"
+  '';
+
+  # If a network consists of alphanumeric chars and `_` and `-`, the network will be stored
+  # as `/var/lib/iwd/<ssid>.<ext>`. In any other case a hex-encoded version of the SSID will
+  # be stored with an `=` as prefix.
+  encodeIfNeeded = file: ext: let
+    allowedChars = lib.stringToCharacters "01234556789abcdefghijklmnopqrstuvwxyz-_ ";
+    skipEncoding = lib.all (char: lib.elem (lib.toLower char) allowedChars) (lib.stringToCharacters file);
+  in
+    "/var/lib/iwd/${if skipEncoding then file else "$(${encodeFileName} \"${file}\")"}.${ext}";
+
+  # The file extension of the network-config determines the type of the network. Currently,
+  # we support public networks (`open`) and networks protected with a passphrase (`psk`).
+  # Anything else, like 802.1x networks are not supported by this module.
+  determineType = cfg: if cfg.psk != null || cfg.passphrase != null then "psk" else "open";
+
+  # Generates a name-value-pair with configurations for a SSID. For further information
+  # about the configuration options, please refer to the upstream docs:
+  # https://iwd.wiki.kernel.org/networkconfigurationsettings
+  predefinedNetworks = lib.flip lib.mapAttrs cfg.networks (name: cfg: {
+    extension = determineType cfg;
+
+    # Cannot use the SSID here: the hex-encode is done at build-time, not eval time
+    # and several special chars in a file name would break `writeText`.
+    file = pkgs.writeText "ssid" (lib.generators.toINI {} ({
+      Settings.AutoConnect = lib.boolToString cfg.autoConnect;
+      Settings.Hidden = lib.boolToString cfg.hidden;
+    } // (lib.optionalAttrs (cfg.psk != null) {
+      Security.PreSharedKey = cfg.psk;
+    }) // (lib.optionalAttrs (cfg.passphrase != null) {
+      Security.Passprase = cfg.passphrase;
+    })));
+  });
 
 in
 {
@@ -25,20 +61,80 @@ in
       type = ini.type;
       default = { };
 
-      example = {
-        Settings.AutoConnect = true;
+      example = lib.literalExpression ''
+        {
+          Settings.AutoConnect = true;
 
-        Network = {
-          EnableIPv6 = true;
-          RoutePriorityOffset = 300;
+          Network = {
+            EnableIPv6 = true;
+            RoutePriorityOffset = 300;
+          };
         };
-      };
+      '';
 
       description = lib.mdDoc ''
-        Options passed to iwd.
-        See [here](https://iwd.wiki.kernel.org/networkconfigurationsettings) for supported options.
+        Options passed to iwd. See <https://iwd.wiki.kernel.org/networkconfigurationsettings> for supported options.
       '';
     };
+
+    networks = mkOption {
+      default = {};
+      example = lib.literalExpression ''
+        { "karlsruhe.freifunk.net" = {};
+          "secured".passphrase = "12345678";
+          "network-with-psk".psk = "bf4c086e055e492373a0f59ff614f61fc2d597a56db94e17a165f9ef1d42c066";
+        };
+      '';
+
+      description = lib.mdDoc ''
+        Declarative configuration of wifi networks for
+        <citerefentry><refentrytitle>iwd</refentrytitle><manvolnum>8</manvolnum></citerefentry>.
+        All networks will be stored in
+        <literal>/var/lib/iwd/&lt;name&gt;.&lt;type&gt;</literal>.
+        Since each network is stored in its own file, declarative networks can be used in an
+        environment with imperatively added networks via
+        <citerefentry><refentrytitle>iwctl</refentrytitle><manvolnum>1</manvolnum></citerefentry>.
+      '';
+
+      type = types.attrsOf (types.submodule {
+        options = {
+          psk = mkOption {
+            type = types.nullOr (types.lengthCheckedString 64 64);
+            default = null;
+            description = lib.mdDoc ''
+              WPA PSK for the currently defined network. This can be generated by using
+              <citerefentry><refentrytitle>wpa_passphrase</refentrytitle><manvolnum>8</manvolnum></citerefentry>.
+            '';
+          };
+
+          passphrase = mkOption {
+            type = types.nullOr (types.lengthCheckedString 8 63);
+            default = null;
+            description = lib.mdDoc ''
+              Raw passphrase for the currently defined network.
+            '';
+          };
+
+          autoConnect = mkOption {
+            default = true;
+            type = types.bool;
+            description = lib.mdDoc ''
+              Disable automatic connection to the network.
+            '';
+          };
+
+          hidden = mkOption {
+            default = false;
+            type = types.bool;
+            description = lib.mdDoc ''
+              Used for hidden networks that don't respond to scans unless their
+              SSID is explicitly specified.
+            '';
+          };
+        };
+      });
+    };
+
   };
 
   config = mkIf cfg.enable {
@@ -47,7 +143,12 @@ in
       message = ''
         Only one wireless daemon is allowed at the time: networking.wireless.enable and networking.wireless.iwd.enable are mutually exclusive.
       '';
-    }];
+    }] ++ (lib.flip lib.mapAttrsToList cfg.networks (name: value: {
+      assertion = value.psk != null -> value.passphrase == null;
+      message = ''
+        Cannot set WPA PSK and raw passphrase at the same time for network ${name}!
+      '';
+    }));
 
     environment.etc."iwd/${configFile.name}".source = configFile;
 
@@ -69,7 +170,27 @@ in
       restartTriggers = [ configFile ];
       serviceConfig.ReadWritePaths = "-/etc/resolv.conf";
     };
+
+    systemd.services.iwd.preStart = mkIf (cfg.networks != {}) (let
+      ssids = lib.flip lib.mapAttrsToList predefinedNetworks (file: content: {
+        inherit (content) file;
+        local = encodeIfNeeded file content.extension;
+      });
+    in ''
+      # Remove all network-configs from `/var/lib/iwd` that are symlinks to a store-path,
+      # but aren't declared in `cfg.networks` (i.e. all networks that were "removed" from
+      # `cfg.networks`).
+      find /var/lib/iwd -type l -lname '${builtins.storeDir}/*' ${lib.optionalString (ssids != {}) ''
+        -not \( ${lib.concatMapStringsSep " -o " ({ local, ... }:
+          "-name '${baseNameOf local}*'")
+        ssids} \) \
+      ''} -delete
+      ${lib.concatMapStrings ({ file, local }: ''
+        ln -sf '${file}' "${local}"
+      '') ssids}
+    '');
+
   };
 
-  meta.maintainers = with lib.maintainers; [ dtzWill ];
+  meta.maintainers = with lib.maintainers; [ dtzWill onny ];
 }
