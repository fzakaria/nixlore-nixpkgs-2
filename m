From: "Remy D. Farley" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/i2pd: refactor with freeform (RFC42), harden service, add secrets handling
Date: Mon, 10 Apr 2023 17:07:34 +0000
Message-ID: <225601.patch.c8f965411e81@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601/commits/c8f965411e812060a9377fa4c2d7d0f84e8b10e0
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |    2 +
 nixos/modules/services/networking/i2pd.nix    | 1240 +++++++----------
 2 files changed, 503 insertions(+), 739 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b05d7808451b..4482f1039a00 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -205,6 +205,8 @@
 
 - `boot.supportedFilesystems.ntfs` installs `ntfsprogs-plus` instead of `ntfs3g` on kernel version 7.1 and later, unless `boot.supportedFilesystems.ntfs-3g` is explicitly enabled.
 
+- `services.i2pd` has been refactored to take [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-compliant `settings`. In order to migrate, you will need to move existing config under `settings` and rename them in accordance with the [upstream config format](https://docs.i2pd.website/en/latest/user-guide/configuration/#available-options). In addition, `inTunnels` and `outTunnels` needs to be renamed to `serverTunnels` and `clientTunnels` respectively.
+
 - The `programs.fuse` module, which provides the `fusermount3` executable and the `/etc/fuse.conf` config file, is now opt-in. The obligation to enable it has been shifted to its various consumers (e.g. gvfs, flatpak, appimage, sshfs). This can break fuse consumers at runtime, that don't explicitly declare that dependency with a module, e.g the mounting functionality in various backup tools (borg, restic, rclone, ...).
 
 - `services.plausible` can now again seed an initial admin user declaratively via [`services.plausible.adminUser.email`](#opt-services.plausible.adminUser.email).
diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index a8b04c4ebfe1..8f327c1952ad 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -6,784 +6,546 @@
 }:
 
 let
-  inherit (lib)
-    mkIf
-    mkOption
-    mkDefault
-    mkEnableOption
-    types
-    optional
-    optionals
-    ;
-  inherit (lib.types)
-    nullOr
-    bool
-    listOf
-    str
-    attrsOf
-    submodule
-    ;
-
-  cfg = config.services.i2pd;
-
-  homeDir = "/var/lib/i2pd";
-
-  strOpt = k: v: k + " = " + v;
-  boolOpt = k: v: k + " = " + lib.boolToString v;
-  intOpt = k: v: k + " = " + toString v;
-  lstOpt = k: xs: k + " = " + lib.concatStringsSep "," xs;
-  optionalNullString = o: s: optional (s != null) (strOpt o s);
-  optionalNullBool = o: b: optional (b != null) (boolOpt o b);
-  optionalNullInt = o: i: optional (i != null) (intOpt o i);
-  optionalEmptyList = o: l: optional ([ ] != l) (lstOpt o l);
-
-  mkEnableTrueOption = name: mkEnableOption name // { default = true; };
-
-  mkEndpointOpt = name: addr: port: {
-    enable = mkEnableOption name;
-    name = mkOption {
-      type = types.str;
-      default = name;
-      description = "The endpoint name.";
-    };
-    address = mkOption {
-      type = types.str;
-      default = addr;
-      description = "Bind address for ${name} endpoint.";
-    };
-    port = mkOption {
-      type = types.port;
-      default = port;
-      description = "Bind port for ${name} endpoint.";
-    };
-  };
-
-  i2cpOpts = name: {
-    length = mkOption {
-      type = types.int;
-      description = "Guaranteed minimum hops for ${name} tunnels.";
-      default = 3;
-    };
-    quantity = mkOption {
-      type = types.int;
-      description = "Number of simultaneous ${name} tunnels.";
-      default = 5;
-    };
-  };
-
-  mkKeyedEndpointOpt =
-    name: addr: port: keyloc:
-    (mkEndpointOpt name addr port)
-    // {
-      keys = mkOption {
-        type = nullOr str;
-        default = keyloc;
-        description = ''
-          File to persist ${lib.toUpper name} keys.
-        '';
-      };
-      inbound = i2cpOpts name;
-      outbound = i2cpOpts name;
-      latency.min = mkOption {
-        type = with types; nullOr int;
-        description = "Min latency for tunnels.";
-        default = null;
-      };
-      latency.max = mkOption {
-        type = with types; nullOr int;
-        description = "Max latency for tunnels.";
-        default = null;
-      };
-    };
-
-  commonTunOpts =
-    name:
-    {
-      outbound = i2cpOpts name;
-      inbound = i2cpOpts name;
-      crypto.tagsToSend = mkOption {
-        type = types.int;
-        description = "Number of ElGamal/AES tags to send.";
-        default = 40;
-      };
-      keys = mkOption {
-        type = types.str;
-        default = name + "-keys.dat";
-        description = "Keyset used for tunnel identity.";
-      };
-    }
-    // mkEndpointOpt name "127.0.0.1" 0;
-
-  sec = name: "\n[" + name + "]";
-  notice = "# DO NOT EDIT -- this file has been generated automatically.";
-  i2pdConf =
-    let
-      opts = [
-        notice
-        (strOpt "loglevel" cfg.logLevel)
-        (boolOpt "logclftime" cfg.logCLFTime)
-        (boolOpt "ipv4" cfg.enableIPv4)
-        (boolOpt "ipv6" cfg.enableIPv6)
-        (boolOpt "notransit" cfg.notransit)
-        (boolOpt "floodfill" cfg.floodfill)
-        (intOpt "netid" cfg.netid)
-      ]
-      ++ (optionalNullInt "bandwidth" cfg.bandwidth)
-      ++ (optionalNullInt "port" cfg.port)
-      ++ (optionalNullString "family" cfg.family)
-      ++ (optionalNullString "datadir" cfg.dataDir)
-      ++ (optionalNullInt "share" cfg.share)
-      ++ (optionalNullBool "ssu" cfg.ssu)
-      ++ (optionalNullBool "ntcp" cfg.ntcp)
-      ++ (optionalNullString "ntcpproxy" cfg.ntcpProxy)
-      ++ (optionalNullString "ifname" cfg.ifname)
-      ++ (optionalNullString "ifname4" cfg.ifname4)
-      ++ (optionalNullString "ifname6" cfg.ifname6)
-      ++ [
-        (sec "limits")
-        (intOpt "transittunnels" cfg.limits.transittunnels)
-        (intOpt "coresize" cfg.limits.coreSize)
-        (intOpt "openfiles" cfg.limits.openFiles)
-        (intOpt "ntcphard" cfg.limits.ntcpHard)
-        (intOpt "ntcpsoft" cfg.limits.ntcpSoft)
-        (intOpt "ntcpthreads" cfg.limits.ntcpThreads)
-        (sec "upnp")
-        (boolOpt "enabled" cfg.upnp.enable)
-        (sec "precomputation")
-        (boolOpt "elgamal" cfg.precomputation.elgamal)
-        (sec "reseed")
-        (boolOpt "verify" cfg.reseed.verify)
-      ]
-      ++ (optionalNullString "file" cfg.reseed.file)
-      ++ (optionalEmptyList "urls" cfg.reseed.urls)
-      ++ (optionalNullString "floodfill" cfg.reseed.floodfill)
-      ++ (optionalNullString "zipfile" cfg.reseed.zipfile)
-      ++ (optionalNullString "proxy" cfg.reseed.proxy)
-      ++ [
-        (sec "trust")
-        (boolOpt "enabled" cfg.trust.enable)
-        (boolOpt "hidden" cfg.trust.hidden)
-      ]
-      ++ (optionalEmptyList "routers" cfg.trust.routers)
-      ++ (optionalNullString "family" cfg.trust.family)
-      ++ [
-        (sec "websockets")
-        (boolOpt "enabled" cfg.websocket.enable)
-        (strOpt "address" cfg.websocket.address)
-        (intOpt "port" cfg.websocket.port)
-        (sec "exploratory")
-        (intOpt "inbound.length" cfg.exploratory.inbound.length)
-        (intOpt "inbound.quantity" cfg.exploratory.inbound.quantity)
-        (intOpt "outbound.length" cfg.exploratory.outbound.length)
-        (intOpt "outbound.quantity" cfg.exploratory.outbound.quantity)
-        (sec "ntcp2")
-        (boolOpt "enabled" cfg.ntcp2.enable)
-        (boolOpt "published" cfg.ntcp2.published)
-        (intOpt "port" cfg.ntcp2.port)
-        (sec "ssu2")
-        (boolOpt "enabled" cfg.ssu2.enable)
-        (boolOpt "published" cfg.ssu2.published)
-        (intOpt "port" cfg.ssu2.port)
-        (sec "addressbook")
-        (strOpt "defaulturl" cfg.addressbook.defaulturl)
-      ]
-      ++ (optionalEmptyList "subscriptions" cfg.addressbook.subscriptions)
-      ++ [
-        (sec "meshnets")
-        (boolOpt "yggdrasil" cfg.yggdrasil.enable)
-      ]
-      ++ (optionalNullString "yggaddress" cfg.yggdrasil.address)
-      ++ (lib.flip map (lib.collect (proto: proto ? port && proto ? address) cfg.proto) (
-        proto:
+  inherit (lib) types;
+
+  coerceMap =
+    mapping: finalType:
+    types.coercedTo (types.enum (lib.attrNames mapping)) (x: mapping.${x}) finalType;
+
+  /*
+    Credential handling pipeline:
+    - Buildtime
+      - User sets { _secret = ...; } for every value expected to be substituted at runtime
+      - credential.finalize recursively traverses configuration inserting placeholder values like "<id>"
+    - Runtime
+      - Systemd ensures that given path exists (`RequiresMountsFor`)
+      - Systemd reads value of each credential to `$CREDENTIALS_DIRECTORY/<id>`
+      - loadCredentialsScript copies config files from /nix/store to /tmp and finally substitutes credentials
+  */
+  credAttrType = "_secret";
+  credPlaceholderAttrType = "_secretPlaceholder";
+  credType = types.addCheck types.attrs (attrs: attrs ? ${credAttrType}) // {
+    merge = loc: defs: {
+      ${credAttrType} =
         let
-          protoOpts = [
-            (sec proto.name)
-            (boolOpt "enabled" proto.enable)
-            (strOpt "address" proto.address)
-            (intOpt "port" proto.port)
-          ]
-          ++ (optionals (proto ? keys) (optionalNullString "keys" proto.keys))
-          ++ (optionals (proto ? auth) (optionalNullBool "auth" proto.auth))
-          ++ (optionals (proto ? user) (optionalNullString "user" proto.user))
-          ++ (optionals (proto ? pass) (optionalNullString "pass" proto.pass))
-          ++ (optionals (proto ? strictHeaders) (optionalNullBool "strictheaders" proto.strictHeaders))
-          ++ (optionals (proto ? hostname) (optionalNullString "hostname" proto.hostname))
-          ++ (optionals (proto ? outproxy) (optionalNullString "outproxy" proto.outproxy))
-          ++ (optionals (proto ? outproxyPort) (optionalNullInt "outproxyport" proto.outproxyPort))
-          ++ (optionals (proto ? outproxyEnable) (optionalNullBool "outproxy.enabled" proto.outproxyEnable));
+          def = lib.mergeEqualOption loc defs;
+          val = def.${credAttrType};
+          path =
+            if types.path.check val then
+              val
+            else
+              throw "Provided `{ ${credAttrType} = ...; }` is not of type `lib.types.path`";
+          id = builtins.hashString "sha256" path;
+          placeholder = if def ? ${credPlaceholderAttrType} then def.${credPlaceholderAttrType} else id;
         in
-        (lib.concatStringsSep "\n" protoOpts)
-      ));
-    in
-    pkgs.writeText "i2pd.conf" (lib.concatStringsSep "\n" opts);
+        {
+          inherit path id placeholder;
+        };
+    };
+  };
+  credSubstituteRec =
+    attr: x:
+    if credType.check x then
+      x.${credAttrType}.${attr}
+    else if lib.isList x then
+      map (credSubstituteRec attr) x
+    else if lib.isAttrs x then
+      lib.mapAttrs (_: v: credSubstituteRec attr v) x
+    else
+      x;
+  credCollectRec =
+    x:
+    if credType.check x then
+      [ x.${credAttrType} ]
+    else if lib.isList x then
+      lib.flatten (lib.map credCollectRec x)
+    else if lib.isAttrs x then
+      lib.flatten (lib.mapAttrsToList (_: v: credCollectRec v) x)
+    else
+      [ ];
+in
+{
+  ###### Interface #####
 
-  tunnelConf =
+  options.services.i2pd =
     let
-      mkOutTunnel =
-        tun:
+      freeformType =
+        with types;
         let
-          outTunOpts = [
-            (sec tun.name)
-            (intOpt "type" tun.type)
-            (intOpt "port" tun.port)
-            (strOpt "destination" tun.destination)
-          ]
-          ++ (optionals (tun ? destinationPort) (optionalNullInt "destinationport" tun.destinationPort))
-          ++ (optionals (tun ? keys) (optionalNullString "keys" tun.keys))
-          ++ (optionals (tun ? address) (optionalNullString "address" tun.address))
-          ++ (optionals (tun ? inbound.length) (optionalNullInt "inbound.length" tun.inbound.length))
-          ++ (optionals (tun ? inbound.quantity) (optionalNullInt "inbound.quantity" tun.inbound.quantity))
-          ++ (optionals (tun ? outbound.length) (optionalNullInt "outbound.length" tun.outbound.length))
-          ++ (optionals (tun ? outbound.quantity) (optionalNullInt "outbound.quantity" tun.outbound.quantity))
-          ++ (optionals (tun ? crypto.tagsToSend) (
-            optionalNullInt "crypto.tagstosend" tun.crypto.tagsToSend
-          ));
+          base = [
+            bool
+            int
+            str
+            credType
+          ];
         in
-        lib.concatStringsSep "\n" outTunOpts;
-
-      mkInTunnel =
-        tun:
-        let
-          inTunOpts = [
-            (sec tun.name)
-            (intOpt "type" tun.type)
-            (intOpt "port" tun.port)
-            (strOpt "host" tun.address)
-          ]
-          ++ (optionals (tun ? keys) (optionalNullString "keys" tun.keys))
-          ++ (optionals (tun ? inPort) (optionalNullInt "inport" tun.inPort))
-          ++ (optionals (tun ? accessList) (optionalEmptyList "accesslist" tun.accessList))
-          ++ (optionals (tun ? inbound.length) (optionalNullInt "inbound.length" tun.inbound.length))
-          ++ (optionals (tun ? inbound.quantity) (optionalNullInt "inbound.quantity" tun.inbound.quantity))
-          ++ (optionals (tun ? outbound.length) (optionalNullInt "outbound.length" tun.outbound.length))
-          ++ (optionals (tun ? outbound.quantity) (optionalNullInt "outbound.quantity" tun.outbound.quantity))
-          ++ (optionals (tun ? crypto.tagsToSend) (
-            optionalNullInt "crypto.tagstosend" tun.crypto.tagsToSend
-          ));
-        in
-        lib.concatStringsSep "\n" inTunOpts;
-
-      allOutTunnels = lib.collect (tun: tun ? port && tun ? destination) cfg.outTunnels;
-      allInTunnels = lib.collect (tun: tun ? port && tun ? address) cfg.inTunnels;
-
-      opts = [ notice ] ++ (map mkOutTunnel allOutTunnels) ++ (map mkInTunnel allInTunnels);
-    in
-    pkgs.writeText "i2pd-tunnels.conf" (lib.concatStringsSep "\n" opts);
-
-  i2pdFlags = lib.concatStringsSep " " (
-    optional (cfg.address != null) ("--host=" + cfg.address)
-    ++ [
-      "--service"
-      ("--conf=" + i2pdConf)
-      ("--tunconf=" + tunnelConf)
-    ]
-  );
-
-in
-
-{
-
-  imports = [
-    (lib.mkRenamedOptionModule [ "services" "i2pd" "extIp" ] [ "services" "i2pd" "address" ])
-  ];
-
-  ###### interface
-
-  options = {
+        attrsOf (
+          nullOr (
+            oneOf (
+              base
+              ++ [
+                (listOf (oneOf base))
+                freeformType
+              ]
+            )
+          )
+        )
+        // {
+          description = "nested (bool, int, string or list of bool, int or string)";
+        };
 
-    services.i2pd = {
+      intOrCoerceMap =
+        mapping: description:
+        lib.mkOption {
+          type = with types; nullOr (coerceMap mapping int);
+          default = null;
+          inherit description;
+        };
 
-      enable = mkEnableOption "I2Pd daemon" // {
-        description = ''
-          Enables I2Pd as a running service upon activation.
-          Please read <https://i2pd.readthedocs.io/en/latest/> for further
-          configuration help.
-        '';
+      # Hopefully helpful enum mappings
+      templates = {
+        # https://i2pd.readthedocs.io/en/latest/user-guide/tunnels/#i2cp-parameters
+        i2cp = {
+          leaseSetType = intOrCoerceMap {
+            "standard" = 3;
+            "encrypted" = 5;
+          } "Type of LeaseSet to be sent";
+          leaseSetEncType = intOrCoerceMap {
+            "ELGAMAL" = 0;
+            "ECIES_P256_SHA256_AES256CBC" = 1;
+            "ECIES_X25519_AEAD" = 4;
+            "ECIES_MLKEM512_X25519_AEAD" = 5;
+            "ECIES_MLKEM768_X25519_AEAD" = 6;
+            "ECIES_MLKEM1024_X25519_AEAD" = 7;
+          } "List of LeaseSet encryption types";
+          leaseSetAuthType = intOrCoerceMap {
+            "none" = 0;
+            "DH" = 1;
+            "PSK" = 2;
+          } "Authentication type for encrypted LeaseSet";
+        };
+        i2p.streaming.profile = intOrCoerceMap {
+          "bulk" = 1;
+          "interactive" = 2;
+        } "Bandwidth usage profile";
+        # This option is part of both client and server tunnels, but not documented as i2cp parameter
+        signaturetype =
+          intOrCoerceMap
+            {
+              "ECDSA-P256" = 1;
+              "ECDSA-P384" = 2;
+              "ECDSA-P521" = 3;
+              "ED25519-SHA512" = 7;
+              "GOSTR3410-A-GOSTR3411-256" = 9;
+              "GOSTR3410-TC26-A-GOSTR3411-512" = 10;
+              "RED25519-SHA512" = 11;
+              "ML-DSA-44" = 12;
+            }
+            ''
+              Signature type for new keys.
+              `ED25519-SHA512` is default.
+              `RED25519-SHA512` is recommended for encrypted leaseset.
+            '';
       };
-
+    in
+    {
+      enable = lib.mkEnableOption "`i2pd` (I2P network router)";
       package = lib.mkPackageOption pkgs "i2pd" { };
-
-      logLevel = mkOption {
-        type = types.enum [
-          "debug"
-          "info"
-          "warn"
-          "error"
-        ];
-        default = "error";
-        description = ''
-          The log level. {command}`i2pd` defaults to "info"
-          but that generates copious amounts of log messages.
-
-          We default to "error" which is similar to the default log
-          level of {command}`tor`.
-        '';
-      };
-
-      logCLFTime = mkEnableOption "full CLF-formatted date and time to log";
-
-      address = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          Your external IP or hostname.
-        '';
-      };
-
-      family = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          Specify a family the router belongs to.
-        '';
-      };
-
-      dataDir = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          Alternative path to storage of i2pd data (RI, keys, peer profiles, ...)
-        '';
-      };
-
-      share = mkOption {
-        type = types.int;
-        default = 100;
-        description = ''
-          Limit of transit traffic from max bandwidth in percents.
-        '';
-      };
-
-      ifname = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          Network interface to bind to.
-        '';
-      };
-
-      ifname4 = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          IPv4 interface to bind to.
-        '';
-      };
-
-      ifname6 = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          IPv6 interface to bind to.
-        '';
-      };
-
-      ntcpProxy = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          Proxy URL for NTCP transport.
-        '';
-      };
-
-      ntcp = mkEnableTrueOption "ntcp";
-      ssu = mkEnableTrueOption "ssu";
-
-      notransit = mkEnableOption "notransit" // {
-        description = ''
-          Tells the router to not accept transit tunnels during startup.
-        '';
-      };
-
-      floodfill = mkEnableOption "floodfill" // {
-        description = ''
-          Makes your router a floodfill, that means what other routers will
-          publish and get LeaseSets and RouterInfos on your router.
-        '';
-      };
-
-      netid = mkOption {
-        type = types.int;
-        default = 2;
-        description = ''
-          I2P overlay netid.
-        '';
-      };
-
-      bandwidth = mkOption {
-        type = with types; nullOr int;
-        default = null;
-        description = ''
-          Set a router bandwidth limit integer in KBps.
-          If not set, {command}`i2pd` defaults to 32KBps.
-        '';
-      };
-
-      port = mkOption {
-        type = with types; nullOr port;
-        default = null;
-        description = ''
-          I2P listen port. If no one is given the router will pick between 9111 and 30777.
-        '';
-      };
-
-      enableIPv4 = mkEnableTrueOption "IPv4 connectivity";
-      enableIPv6 = mkEnableOption "IPv6 connectivity";
-      nat = mkEnableTrueOption "NAT bypass";
-
-      upnp.enable = mkEnableOption "UPnP service discovery";
-      upnp.name = mkOption {
-        type = types.str;
-        default = "I2Pd";
-        description = ''
-          Name i2pd appears in UPnP forwardings list.
-        '';
-      };
-
-      precomputation.elgamal = mkEnableTrueOption "Precomputed ElGamal tables" // {
-        description = ''
-          Whenever to use precomputated tables for ElGamal.
-          {command}`i2pd` defaults to `false`
-          to save 64M of memory (and looses some performance).
-
-          We default to `true` as that is what most
-          users want anyway.
-        '';
-      };
-
-      reseed.verify = mkEnableOption "SU3 signature verification";
-
-      reseed.file = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          Full path to SU3 file to reseed from.
-        '';
-      };
-
-      reseed.urls = mkOption {
-        type = listOf str;
-        default = [ ];
-        description = ''
-          Reseed URLs.
-        '';
-      };
-
-      reseed.floodfill = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          Path to router info of floodfill to reseed from.
-        '';
-      };
-
-      reseed.zipfile = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          Path to local .zip file to reseed from.
-        '';
-      };
-
-      reseed.proxy = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          URL for reseed proxy, supports http/socks.
-        '';
-      };
-
-      addressbook.defaulturl = mkOption {
-        type = types.str;
-        default = "http://joajgazyztfssty4w2on5oaqksz6tqoxbduy553y34mf4byv6gpq.b32.i2p/export/alive-hosts.txt";
-        description = ''
-          AddressBook subscription URL for initial setup
-        '';
-      };
-      addressbook.subscriptions = mkOption {
-        type = listOf str;
-        default = [
-          "http://inr.i2p/export/alive-hosts.txt"
-          "http://i2p-projekt.i2p/hosts.txt"
-          "http://stats.i2p/cgi-bin/newhosts.txt"
-        ];
-        description = ''
-          AddressBook subscription URLs
-        '';
-      };
-
-      trust.enable = mkEnableOption "explicit trust options";
-
-      trust.family = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          Router Family to trust for first hops.
-        '';
-      };
-
-      trust.routers = mkOption {
-        type = listOf str;
-        default = [ ];
-        description = ''
-          Only connect to the listed routers.
-        '';
-      };
-
-      trust.hidden = mkEnableOption "router concealment";
-
-      websocket = mkEndpointOpt "websockets" "127.0.0.1" 7666;
-
-      exploratory.inbound = i2cpOpts "exploratory";
-      exploratory.outbound = i2cpOpts "exploratory";
-
-      ntcp2.enable = mkEnableTrueOption "NTCP2";
-      ntcp2.published = mkEnableOption "NTCP2 publication";
-      ntcp2.port = mkOption {
-        type = types.port;
-        default = 0;
-        description = ''
-          Port to listen for incoming NTCP2 connections (0=auto).
-        '';
-      };
-
-      ssu2 = {
-        enable = mkEnableTrueOption "SSU2";
-        published = mkEnableOption "SSU2 publication";
-        port = mkOption {
-          type = types.port;
-          default = 0;
-          description = ''
-            Port to listen for incoming SSU2 connections (0=auto).
-          '';
+      gracefulShutdown = lib.mkEnableOption "" // {
+        description = ''
+          If true, i2pd will wait for transit connections to close.
+          Enabling this option **may delay system shutdown/reboot/rebuild-switch up to 10 minutes!**
+        '';
+      };
+      autoRestart = lib.mkEnableOption "" // {
+        default = true;
+        description = "If true, i2pd will be restarted on failure (does not affect clean exit)";
+      };
+      settings = lib.mkOption {
+        description = ''
+          Free-form main i2pd configuration. Options are passed to `i2pd.conf`.
+          See <https://i2pd.readthedocs.io/en/latest/user-guide/configuration/>
+
+          Any free-formed option value can be substituted with contents of a
+          provided file by setting it to `{ ${credAttrType} = <path>; }`. The
+          file is read **at runtime** before i2pd service starts, file
+          permissions are ignored.
+        '';
+        type = types.submodule {
+          inherit freeformType;
+          options = {
+            loglevel = lib.mkOption {
+              type = types.enum [
+                "debug"
+                "info"
+                "warn"
+                "error"
+                "critical"
+                "none"
+              ];
+              default = "error";
+              description = "The log level";
+            };
+            bandwidth = lib.mkOption {
+              type =
+                with types;
+                nullOr (
+                  coerceMap
+                    {
+                      "32KBps" = "L";
+                      "256KBps" = "O";
+                      "2048KBps" = "P";
+                      "UNLIMITED" = "X";
+                    }
+                    (oneOf [
+                      ints.positive
+                      (enum [
+                        "L"
+                        "O"
+                        "P"
+                        "X"
+                      ])
+                    ])
+                );
+              default = null;
+              description = ''
+                Set a router bandwidth limit: integer in KBps or alias.
+                Note that integer bandwidth will be rounded.
+                If not set, i2pd defaults to `32KBps`.
+              '';
+            };
+          };
+          config = {
+            http.enabled = lib.mkDefault true;
+            httpproxy.enabled = lib.mkDefault true;
+            socksproxy.enabled = lib.mkDefault true;
+            sam.enabled = lib.mkDefault false;
+            bob.enabled = lib.mkDefault false;
+            i2cp.enabled = lib.mkDefault false;
+            i2pcontrol.enabled = lib.mkDefault false;
+
+            precomputation.elgamal = lib.mkDefault true;
+
+            # Overridden as CLI args
+            conf = null;
+            tunconf = null;
+            datadir = null;
+            # May not work as expected with DynamicUser=true
+            pidfile = null;
+            log = null;
+            logfile = null;
+            # May interfere with the systemd service
+            daemon = null;
+            service = null;
+          };
         };
-      };
+        default = { };
+        example = lib.literalExpression ''
+          {
+            meshnets.yggdrasil = true; # Enable yggdrasil network support
 
-      limits.transittunnels = mkOption {
-        type = types.int;
-        default = 2500;
-        description = ''
-          Maximum number of active transit sessions.
+            port = {
+              ${credAttrType} = "/run/secrets/i2pd-port";
+              ${credPlaceholderAttrType} = 0; # An optional placeholder value used when checking configuration
+            };
+          }
         '';
       };
 
-      limits.coreSize = mkOption {
-        type = types.int;
-        default = 0;
+      # Server/generic tunnels
+      serverTunnels = lib.mkOption {
         description = ''
-          Maximum size of corefile in Kb (0 - use system limit).
+          Free-form "server" tunnels. Options are passed to `tunnels.conf`.
+          Mnemonic: we serving some service to others.
+          See <https://i2pd.readthedocs.io/en/latest/user-guide/tunnels/#servergeneric-tunnels>
         '';
+        type = types.attrsOf (
+          types.submodule {
+            inherit freeformType;
+            options = {
+              host = lib.mkOption {
+                type = types.either types.str credType;
+                description = "IP address of server (on this address i2pd will send data from I2P)";
+              };
+              port = lib.mkOption {
+                type = types.port;
+                description = "Port of server tunnel (on this port i2pd will send data from I2P)";
+              };
+              inherit (templates) signaturetype i2cp i2p;
+            };
+          }
+        );
+        default = { };
       };
 
-      limits.openFiles = mkOption {
-        type = types.int;
-        default = 0;
+      # Client tunnels
+      clientTunnels = lib.mkOption {
         description = ''
-          Maximum number of open files (0 - use system default).
+          Free-form "client" tunnels. Options are passed to `tunnels.conf`.
+          Mnemonic: we connect to someone as a client.
+          See <https://i2pd.readthedocs.io/en/latest/user-guide/tunnels/#client-tunnels>
         '';
+        type = types.attrsOf (
+          types.submodule {
+            inherit freeformType;
+            options = {
+              port = lib.mkOption {
+                type = types.port;
+                description = "Port of client tunnel (on this port i2pd will receive data)";
+              };
+              destination = lib.mkOption {
+                type = types.either types.str credType;
+                description = "Remote endpoint, I2P hostname or b32.i2p address";
+              };
+              inherit (templates) signaturetype i2cp i2p;
+            };
+          }
+        );
+        default = { };
+        # Taken from i2pd's contrib/tunnels.conf
+        # LiteralExpression prevents unpacking of `i2p.streaming.profile`
+        example = lib.literalExpression ''
+          {
+            "irc-ilita" = {
+              address = "127.0.0.1";
+              port = 6668;
+              destination = "irc.ilita.i2p";
+              destinationport = 6667;
+              keys = "irc-keys.dat";
+              i2p.streaming.profile = "interactive";
+            };
+          }
+        '';
+      };
+
+      # TODO: Remove in NixOS 27.11
+      mkSecret = lib.mkOption {
+        type = types.anything;
+        readOnly = true;
+        default =
+          path:
+          lib.warn "`mkSecret` function is deprecated. Replace it with `{ ${credAttrType} = <path>; }`" {
+            ${credAttrType} = path;
+          };
+        description = "Deprecated. Use `{ ${credAttrType} = <path>; }` directly";
       };
+    };
 
-      limits.ntcpHard = mkOption {
-        type = types.int;
-        default = 0;
-        description = ''
-          Maximum number of active transit sessions.
-        '';
-      };
+  imports =
+    let
+      option = option: lib.splitString "." "services.i2pd.${option}";
+      rename = from: to: lib.mkRenamedOptionModule (option from) (option to);
+    in
+    [
+      (rename "inTunnels" "serverTunnels")
+      (rename "outTunnels" "clientTunnels")
+    ];
 
-      limits.ntcpSoft = mkOption {
-        type = types.int;
-        default = 0;
-        description = ''
-          Threshold to start probabalistic backoff with ntcp sessions (default: use system limit).
-        '';
-      };
+  ###### Implementation ######
 
-      limits.ntcpThreads = mkOption {
-        type = types.int;
-        default = 1;
-        description = ''
-          Maximum number of threads used by NTCP DH worker.
-        '';
-      };
+  config =
+    let
+      cfg = config.services.i2pd;
+
+      /*
+        Configuration generator. Similar to `pkgs.formats.ini`, but with few distinctions:
+        - Out-of-section options are allowed and printed on top of a file.
+        - Nested sub-values (`a.b.c = ...`) coerced to (`"a.b.c" = ...`).
+      */
+      unwrapPrefixes =
+        attrset:
+        let
+          unwrap = (
+            prefix: attrset:
+            lib.concatLists (
+              lib.mapAttrsToList (
+                k: v:
+                if lib.isAttrs v then
+                  unwrap (prefix + k + ".") v
+                else
+                  [
+                    {
+                      name = prefix + k;
+                      value = v;
+                    }
+                  ]
+              ) attrset
+            )
+          );
+        in
+        lib.listToAttrs (unwrap "" attrset);
 
-      yggdrasil.enable = mkEnableOption "Yggdrasil";
+      removeNulls = lib.filterAttrsRecursive (_: v: !isNull v);
 
-      yggdrasil.address = mkOption {
-        type = nullOr str;
-        default = null;
-        description = ''
-          Your local yggdrasil address. Specify it if you want to bind your router to a
-          particular address.
-        '';
+      # I2pd-style ini allows lists, dented by comma separated values, and spaces between key and value
+      ini = pkgs.formats.iniWithGlobalSection {
+        listToValue = lib.concatMapStringsSep "," (lib.generators.mkValueStringDefault { });
+        mkKeyValue = lib.generators.mkKeyValueDefault { } " = ";
       };
 
-      proto.http = (mkEndpointOpt "http" "127.0.0.1" 7070) // {
-
-        auth = mkEnableOption "webconsole authentication";
-
-        user = mkOption {
-          type = types.str;
-          default = "i2pd";
-          description = ''
-            Username for webconsole access
-          '';
-        };
-
-        pass = mkOption {
-          type = types.str;
-          default = "i2pd";
-          description = ''
-            Password for webconsole access.
-          '';
+      genConfig =
+        name: attrs:
+        ini.generate name {
+          globalSection = removeNulls (lib.filterAttrs (_: v: !lib.isAttrs v) attrs);
+          sections = removeNulls (
+            lib.mapAttrs (_: v: unwrapPrefixes v) (lib.filterAttrs (_: v: lib.isAttrs v) attrs)
+          );
         };
 
-        strictHeaders = mkOption {
-          type = nullOr bool;
-          default = null;
-          description = ''
-            Enable strict host checking on WebUI.
-          '';
-        };
-
-        hostname = mkOption {
-          type = nullOr str;
-          default = null;
-          description = ''
-            Expected hostname for WebUI.
-          '';
-        };
-      };
-
-      proto.httpProxy = (mkKeyedEndpointOpt "httpproxy" "127.0.0.1" 4444 "httpproxy-keys.dat") // {
-        outproxy = mkOption {
-          type = nullOr str;
-          default = null;
-          description = "Upstream outproxy bind address.";
+      genTunnels =
+        name: attrs:
+        ini.generate name {
+          sections = (lib.mapAttrs (_: unwrapPrefixes) (removeNulls attrs));
         };
-      };
-      proto.socksProxy = (mkKeyedEndpointOpt "socksproxy" "127.0.0.1" 4447 "socksproxy-keys.dat") // {
-        outproxyEnable = mkEnableOption "SOCKS outproxy";
-        outproxy = mkOption {
-          type = types.str;
-          default = "127.0.0.1";
-          description = "Upstream outproxy bind address.";
-        };
-        outproxyPort = mkOption {
-          type = types.port;
-          default = 4444;
-          description = "Upstream outproxy bind port.";
-        };
-      };
 
-      proto.sam = mkEndpointOpt "sam" "127.0.0.1" 7656;
-      proto.bob = mkEndpointOpt "bob" "127.0.0.1" 2827;
-      proto.i2cp = mkEndpointOpt "i2cp" "127.0.0.1" 7654;
-      proto.i2pControl = mkEndpointOpt "i2pcontrol" "127.0.0.1" 7650;
-
-      outTunnels = mkOption {
-        default = { };
-        type = attrsOf (
-          submodule (
-            { name, ... }:
-            {
-              options = {
-                type = mkOption {
-                  type = types.enum [
-                    "client"
-                    "udpclient"
-                  ];
-                  default = "client";
-                  description = "Tunnel type.";
-                };
-                destination = mkOption {
-                  type = types.str;
-                  description = "Remote endpoint, I2P hostname or b32.i2p address.";
-                };
-                destinationPort = mkOption {
-                  type = with types; nullOr port;
-                  default = null;
-                  description = "Connect to particular port at destination.";
-                };
-              }
-              // commonTunOpts name;
-              config = {
-                name = mkDefault name;
-              };
-            }
+      gen = attr: {
+        conf = genConfig "i2pd.conf" (credSubstituteRec attr cfg.settings);
+        tunconf = genTunnels "i2pd-tunnels.conf" (
+          lib.mapAttrs' (k: v: lib.nameValuePair "client-${k}" (v // { "type" = "client"; })) (
+            credSubstituteRec attr cfg.clientTunnels
           )
-        );
-        description = ''
-          Connect to someone as a client and establish a local accept endpoint
-        '';
-      };
-
-      inTunnels = mkOption {
-        default = { };
-        type = attrsOf (
-          submodule (
-            { name, ... }:
-            {
-              options = {
-                type = mkOption {
-                  type = types.enum [
-                    "server"
-                    "http"
-                    "irc"
-                    "udpserver"
-                  ];
-                  default = "server";
-                  description = "Tunnel type.";
-                };
-                inPort = mkOption {
-                  type = types.port;
-                  default = 0;
-                  description = "Service port. Default to the tunnel's listen port.";
-                };
-                accessList = mkOption {
-                  type = listOf str;
-                  default = [ ];
-                  description = "I2P nodes that are allowed to connect to this service.";
-                };
-              }
-              // commonTunOpts name;
-              config = {
-                name = mkDefault name;
-              };
-            }
+          // lib.mapAttrs' (k: v: lib.nameValuePair "server-${k}" (v // { "type" = "server"; })) (
+            credSubstituteRec attr cfg.serverTunnels
           )
         );
-        description = ''
-          Serve something on I2P network at port and delegate requests to address inPort.
-        '';
       };
-    };
-  };
-
-  ###### implementation
 
-  config = mkIf cfg.enable {
-
-    users.users.i2pd = {
-      group = "i2pd";
-      description = "I2Pd User";
-      home = homeDir;
-      createHome = true;
-      uid = config.ids.uids.i2pd;
-    };
+      i2pdConfig = gen "id";
+      i2pdCheckedConfig = gen "placeholder";
+
+      # List of all passed credentials: `[ { id = ...; path = ...; } ... ]`
+      credentials = credCollectRec [
+        cfg.settings
+        cfg.clientTunnels
+        cfg.serverTunnels
+      ];
+
+      loadCredentialsScript =
+        pkgs.writeShellScript "i2pd-load-credentials"
+          # sh
+          ''
+            set -euo pipefail
+
+            # If no credential declared, `CREDENTIALS_DIRECTORY` is unset
+            ids=(''${CREDENTIALS_DIRECTORY:+$(ls "$CREDENTIALS_DIRECTORY")})
+
+            # For every cli argument
+            for arg in "$@"; do
+              # Split argument at "=", assign first part to `out` and second part to `in`
+              arg=(''${arg//=/ })
+              out="''${arg[0]}"
+              in="''${arg[1]}"
+
+              # Copy file, set permissions
+              cp "$in" "$out"
+              chmod u=rw,g=,o= "$out"
+
+              # Try substitute all known credentials
+              for id in "''${ids[@]}"; do
+                ${lib.getExe pkgs.replace-secret} "$id" "$CREDENTIALS_DIRECTORY/$id" "$out"
+              done
+            done
+          '';
+    in
+    lib.mkIf cfg.enable {
+      system.checks = lib.optional (with pkgs.stdenv; buildPlatform.system == hostPlatform.system) (
+        pkgs.runCommand "services.i2pd.check-i2pd.conf" { }
+          # sh
+          ''
+            set -euo pipefail
+            i2pd="${lib.getExe cfg.package}"
+            conf="${i2pdCheckedConfig.conf}"
+            tunconf="${i2pdCheckedConfig.tunconf}"
+
+            # Disable connectivity, in case build sandbox is disabled
+            echo "ipv4 = false" >>conf
+            echo "ipv6 = false" >>conf
+            grep -Pv "^(ipv4|ipv6)[\s=]" "$conf" >>conf
+            opts="$("$i2pd" --help | grep -Eo "^  --\S*port(udp)? arg" | sed "s/ arg\$/=0/g")"
+
+            echo Checking "$conf"
+            ok=
+            while read line; do
+              case "$line" in
+                *none*i2pd*starting...*)
+                  [[ -z "$ok" ]] && ok=1
+                  kill -s INT $(cat pidfile)
+                  ;;
+                *critical*)
+                  ok=0
+                  ;;
+              esac
+            done < <(
+              "$i2pd" \
+                --pidfile=pidfile --loglevel=critical --datadir=datadir \
+                --conf="$conf" --tunconf="$tunconf" \
+                $opts 2>&1 \
+                | tee /dev/stderr
+            )
+            [[ "$ok" != "1" ]] && exit 1
+
+            touch $out
+          ''
+      );
+
+      systemd.services.i2pd = {
+        description = "Minimal I2P router";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        unitConfig = {
+          RequiresMountsFor = map (cred: cred.path) credentials;
+        };
 
-    users.groups.i2pd.gid = config.ids.gids.i2pd;
-
-    systemd.services.i2pd = {
-      description = "Minimal I2P router";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        User = "i2pd";
-        WorkingDirectory = homeDir;
-        Restart = "on-abort";
-        ExecStart = "${cfg.package}/bin/i2pd ${i2pdFlags}";
+        serviceConfig = {
+          User = "i2pd";
+          Group = "i2pd";
+          DynamicUser = true;
+          StateDirectory = [ "i2pd" ];
+
+          # Load credentials
+          LoadCredential = lib.forEach credentials (cred: "${cred.id}:${cred.path}");
+          ExecStartPre = lib.escapeShellArgs [
+            loadCredentialsScript
+            "%T/conf=${i2pdConfig.conf}" # "%T" is temporary directory, usually `/tmp`
+            "%T/tunconf=${i2pdConfig.tunconf}"
+          ];
+
+          ExecStart = lib.escapeShellArgs [
+            "${lib.getExe cfg.package}"
+            "--datadir=%S/i2pd" # "%S" is systemd state directory, usually `/var/lib`
+            "--conf=%T/conf"
+            "--tunconf=%T/tunconf"
+          ];
+          Restart = if cfg.autoRestart then "on-failure" else "no";
+          KillSignal = if cfg.gracefulShutdown then "SIGINT" else "SIGTERM";
+          TimeoutStopSec = if cfg.gracefulShutdown then "10m" else "30s";
+          SendSIGKILL = true;
+          # Hardening
+          # Taken from https://gitlab.archlinux.org/archlinux/packaging/packages/i2pd/-/blob/8b18a2084e3955fa14a1853fc7fcaa58cc05e21a/030-i2pd-systemd-service-hardening.patch
+          PrivateTmp = true;
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          PrivateDevices = true;
+          ProtectKernelTunables = true;
+          ProtectControlGroups = true;
+          NoNewPrivileges = true;
+          MemoryDenyWriteExecute = true;
+          LockPersonality = true;
+          SystemCallFilter = "@system-service";
+          RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
+          ProtectHostname = true;
+          ProtectClock = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectProc = "invisible";
+          ProcSubset = "pid";
+          PrivateMounts = true;
+          PrivateUsers = true;
+          RemoveIPC = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+        };
       };
     };
-  };
 }
