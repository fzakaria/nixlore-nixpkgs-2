From: "Victor Nawothnig" <Victor.Nawothnig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stunnel: Add globalConfig and switch to freeform for servers/clients
Date: Wed, 21 Jul 2021 17:28:11 +0000
Message-ID: <130964.patch.d402c09fbfa2@nixpkgs.nixlore.dev>
In-Reply-To: <130964@nixpkgs.nixlore.dev>
References: <130964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130964/commits/d402c09fbfa2f04a9b0b158161ae0bbf07dbac46
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   6 +
 .../manual/release-notes/rl-2111.section.md   |   2 +
 nixos/modules/services/networking/stunnel.nix | 251 ++++++++++--------
 nixos/tests/stunnel.nix                       |  29 ++
 4 files changed, 176 insertions(+), 112 deletions(-)
 create mode 100644 nixos/tests/stunnel.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f6d07ac77a81..9d15c24e4992 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2691,6 +2691,12 @@
     githubId = 997543;
     name = "Dmitry Malikov";
   };
+  dminuoso = {
+    email = "Victor.Nawothnig+nix@icloud.com";
+    github = "dminuoso";
+    githubId = 20192137;
+    name = "Victor Nawothnig";
+  };
   DmitryTsygankov = {
     email = "dmitry.tsygankov@gmail.com";
     github = "DmitryTsygankov";
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 172fe9bbcadc..d784b4d10a96 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -155,3 +155,5 @@ pt-services.clipcat.enable).
 - The wordpress module provides a new interface which allows to use different webservers with the new option [`services.wordpress.webserver`](options.html#opt-services.wordpress.webserver).  Currently `httpd` and `nginx` are supported. The definitions of wordpress sites should now be set in [`services.wordpress.sites`](options.html#opt-services.wordpress.sites).
 
   Sites definitions that use the old interface are automatically migrated in the new option. This backward compatibility will be removed in 22.05.
+
+- The `stunnel` module now allows configuring every available option in stunnel. The existing submodules are now freeform, and a new option [`services.stunnel.globalConfig`](options.html#opt-services.stunnel.globalConfig) has been added. This is backwards compatible, existing installations can remain unchanged.
diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index fe1616f411f0..e94f7739dced 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -5,82 +5,148 @@ with lib;
 let
 
   cfg = config.services.stunnel;
-  yesNo = val: if val then "yes" else "no";
 
-  verifyChainPathAssert = n: c: {
-    assertion = c.verifyHostname == null || (c.verifyChain || c.verifyPeer);
-    message =  "stunnel: \"${n}\" client configuration - hostname verification " +
-      "is not possible without either verifyChain or verifyPeer enabled";
-  };
+  # lines :: [String] -> String
+  # Intersperse with newlines and concatenate
+  lines = concatStringsSep "\n";
+
+  # noNullOrEmpty :: AttrSet -> AttrSet
+  # Remove all null or empty list attributes from an attribute set.
+  noNullOrEmpty = filterAttrs (_: v: v != null && v != []);
+
+  # mapKeys :: (String -> String) -> AttrSet -> AttrSet
+  # Map over just the keys of an attribute set with a function.
+  # If the function is not injective, the attrset might lose values.
+  mapKeys = f: as: mapAttrs' (n: v: nameValuePair (f n) v);
+
+  # renameKeys :: AttrSet -> AttrSet -> AttrSet
+  # Given an AttrSet of Strings, rename all keys of the second attribute set with
+  # the matching value of the first attribute set. If the attribute is not found,
+  # it is kept
+  renameKeys = r: as: mapKeys (k: as.${k} or k) as;
+
+  # Rename the service keys from nixos-style naming to stunnel names.
+  renameServiceCfg = n: v:
+    let rename = renameKeys { verifyHostName = "checkHost"; certMode = "OCSPaia"; };
+    in nameValuePair n (rename v);
+
+  # mkEntry :: String -> a -> String
+  # Make a single stunnel-style config entry by converting bools to "yes" or "no"
+  # and everything else to string via toString.
+  mkEntry = name: value:
+    let
+      val = if value == true then "yes"
+            else if value == false then "no"
+            else if (builtins.isList value) then (lines (map (mkEntry name) value))
+            else toString value;
+    in "${name} = ${val}";
+
+  # Make an stunnel service config section fom a client or server.
+  mkService = n: v: lines (["[${n}]"] ++ mapAttrsToList mkEntry (noNullOrEmpty v));
+
+  # The full and final text of the stunnel config.
+  configText = lines [ (lines (mapAttrsToList mkEntry (noNullOrEmpty cfg.globalConfig)))
+                       "; ----- SERVER CONFIGURATIONS -----"
+                       (lines (mapAttrsToList mkService cfg.servers))
+                       "; ----- CLIENT CONFIGURATIONS -----"
+                       (lines (mapAttrsToList mkService cfg.clients))
+                     ];
 
   serverConfig = {
-    options = {
-      accept = mkOption {
-        type = types.either types.str types.int;
-        description = ''
-          On which [host:]port stunnel should listen for incoming TLS connections.
-          Note that unlike other softwares stunnel ipv6 address need no brackets,
-          so to listen on all IPv6 addresses on port 1234 one would use ':::1234'.
-        '';
-      };
+    freeformType = types.attrsOf (types.nullOr (types.oneOf
+      [ types.str
+        types.path
+        types.bool
+        types.int
+        (types.listOf types.str)
+      ]));
+
+    options.client = mkOption {
+      type = types.bool;
+      default = false;
+      readOnly = true;
+      description = "Set this service to run in server mode";
+    };
 
-      connect = mkOption {
-        type = types.int;
-        description = "To which port the decrypted connection should be forwarded.";
-      };
+    options.accept = mkOption {
+      type = types.oneOf [types.str types.int];
+      description = ''
+        Listen address '[host:]port' or unix domain socket, where the tunnel for the local service is exposed at.
+        Note: If no host is specified, this will bind on all IP addresses.
+      '';
+      example = "localhost:1234";
+    };
 
-      cert = mkOption {
-        type = types.path;
-        description = "File containing both the private and public keys.";
-      };
+    options.connect = mkOption {
+      type = types.oneOf [types.str types.int];
+      description = ''
+        Destination address '[host:]port' or unix domain socket a local service listens on.
+        Note: If no host is specified, localhost is assumed.
+      '';
+      example = "localhost:1234";
+    };
+
+    options.options = mkOption {
+      type = types.listOf types.str;
+      default = if cfg.enableInsecureSSLv3 then ["-NO_SSLv3"] else [];
+      description = "SSL options for stunnel";
     };
   };
 
   clientConfig = {
-    options = {
-      accept = mkOption {
-        type = types.str;
-        description = "IP:Port on which connections should be accepted.";
-      };
-
-      connect = mkOption {
-        type = types.str;
-        description = "IP:Port destination to connect to.";
-      };
-
-      verifyChain = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Check if the provided certificate has a valid certificate chain (against CAPath).";
-      };
-
-      verifyPeer = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Check if the provided certificate is contained in CAPath.";
-      };
+    freeformType = types.attrsOf (types.nullOr (types.oneOf
+      [ types.str
+        types.path
+        types.bool
+        types.int
+        (types.listOf types.str)
+      ]));
+
+    options.client = mkOption {
+      type = types.bool;
+      default = true;
+      readOnly = true;
+      description = "Set this service to run in client mode";
+    };
 
-      CAPath = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        description = "Path to a directory containing certificates to validate against.";
-      };
+    options.accept = mkOption {
+      type = types.oneOf [types.str types.int];
+      description = ''
+        Listen address '[host:]port' or unix domain socket, for a local client to connect to.
+        Note: If no host is specified, this will bind on all IP addresses.
+      '';
+      example = "localhost:1234";
+    };
 
-      CAFile = mkOption {
-        type = types.nullOr types.path;
-        default = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
-        description = "Path to a file containing certificates to validate against.";
-      };
+    options.connect = mkOption {
+      type = types.oneOf [types.str types.int];
+      description = ''
+        Listen address '[host:]port' or unix domain socket of the remote stunnel server.
+        Note: If no host is specified, localhost is assumed.
+      '';
+      example = "localhost:1234";
+    };
 
-      verifyHostname = mkOption {
-        type = with types; nullOr str;
-        default = null;
-        description = "If set, stunnel checks if the provided certificate is valid for the given hostname.";
-      };
+    options.options = mkOption {
+      type = types.listOf types.str;
+      default = if cfg.enableInsecureSSLv3 then ["-NO_SSLv3"] else [];
+      description = "SSL options for stunnel";
     };
   };
 
-
+  globalConfig = {
+    freeformType = types.attrsOf (types.nullOr (types.oneOf
+      [ types.str
+        types.path
+        types.bool
+        types.int
+        (types.listOf types.str)
+      ]));
+    options.setuid = mkOption { type = types.nullOr types.str; default = cfg.user; };
+    options.setgid = mkOption { type = types.nullOr types.str; default = cfg.group; };
+    options.debug = mkOption { type = types.nullOr types.str; default = cfg.logLevel; };
+    options.fips = mkOption { type = types.nullOr types.bool; default = cfg.fipsMode; };
+  };
 in
 
 {
@@ -90,6 +156,13 @@ in
   options = {
 
     services.stunnel = {
+      globalConfig = mkOption {
+        type = types.submodule globalConfig;
+        default = {};
+        description = ''
+          Contents of stunnel config file.
+        '';
+      };
 
       enable = mkOption {
         type = types.bool;
@@ -111,7 +184,7 @@ in
 
       logLevel = mkOption {
         type = types.enum [ "emerg" "alert" "crit" "err" "warning" "notice" "info" "debug" ];
-        default = "info";
+        default = "notice";
         description = "Verbosity of stunnel output.";
       };
 
@@ -127,7 +200,6 @@ in
         description = "Enable support for the insecure SSLv3 protocol.";
       };
 
-
       servers = mkOption {
         description = "Define the server configuations.";
         type = with types; attrsOf (submodule serverConfig);
@@ -163,56 +235,15 @@ in
 
     assertions = concatLists [
       (singleton {
-        assertion = (length (attrValues cfg.servers) != 0) || ((length (attrValues cfg.clients)) != 0);
+        assertion = length (attrValues cfg.servers) != 0
+                 || length (attrValues cfg.clients) != 0;
         message = "stunnel: At least one server- or client-configuration has to be present.";
       })
-
-      (mapAttrsToList verifyChainPathAssert cfg.clients)
     ];
 
     environment.systemPackages = [ pkgs.stunnel ];
 
-    environment.etc."stunnel.cfg".text = ''
-      ${ if cfg.user != null then "setuid = ${cfg.user}" else "" }
-      ${ if cfg.group != null then "setgid = ${cfg.group}" else "" }
-
-      debug = ${cfg.logLevel}
-
-      ${ optionalString cfg.fipsMode "fips = yes" }
-      ${ optionalString cfg.enableInsecureSSLv3 "options = -NO_SSLv3" }
-
-      ; ----- SERVER CONFIGURATIONS -----
-      ${ lib.concatStringsSep "\n"
-           (lib.mapAttrsToList
-             (n: v: ''
-               [${n}]
-               accept = ${toString v.accept}
-               connect = ${toString v.connect}
-               cert = ${v.cert}
-
-             '')
-           cfg.servers)
-      }
-
-      ; ----- CLIENT CONFIGURATIONS -----
-      ${ lib.concatStringsSep "\n"
-           (lib.mapAttrsToList
-             (n: v: ''
-               [${n}]
-               client = yes
-               accept = ${v.accept}
-               connect = ${v.connect}
-               verifyChain = ${yesNo v.verifyChain}
-               verifyPeer = ${yesNo v.verifyPeer}
-               ${optionalString (v.CAPath != null) "CApath = ${v.CAPath}"}
-               ${optionalString (v.CAFile != null) "CAFile = ${v.CAFile}"}
-               ${optionalString (v.verifyHostname != null) "checkHost = ${v.verifyHostname}"}
-               OCSPaia = yes
-
-             '')
-           cfg.clients)
-      }
-    '';
+    environment.etc."stunnel.cfg".text = configText;
 
     systemd.services.stunnel = {
       description = "stunnel TLS tunneling service";
@@ -227,11 +258,7 @@ in
     };
 
     meta.maintainers = with maintainers; [
-      # Server side
-      lschuermann
-      # Client side
-      das_j
+      dminuoso
     ];
   };
-
 }
diff --git a/nixos/tests/stunnel.nix b/nixos/tests/stunnel.nix
new file mode 100644
index 000000000000..66bbca697d05
--- /dev/null
+++ b/nixos/tests/stunnel.nix
@@ -0,0 +1,29 @@
+import ./make-test-python.nix ({ pkgs, lib, ...}:
+let pskFile = pkgs.writeText "psk-secrets" "nc-proxy:oaP4EishaeSaishei6rio6xeeph3az";
+in {
+  nodes = {
+    server = {
+      services.stunnel.enable = true;
+      services.stunnel.servers."nc-server" =
+        { accept = "/tmp/nc.sock";
+          connect = "localhost:4002";
+          ciphers = "PSK";
+          PSKsecrets = pskFile;
+        };
+      services.stunnel.clients."nc-server" =
+        { accept = "localhost:4001";
+          connect = "/tmp/nc.sock";
+          ciphers = "PSK";
+          PSKsecrets = pskFile;
+        };
+    };
+  };
+
+  testScript = ''
+    server.wait_for_unit("stunnel.service")
+    server.execute("nc -l 4002 &")
+    with subtest("stunnel set up with PSK works correctly"):
+      server.succeed("nc localhost 4001 -z")
+  '';
+  maintainers = with lib.maintainers; [ dminuoso ];
+})
