From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] murmur: Replace every occurrence of `murmur` with `mumble-server`
Date: Fri, 01 Oct 2021 12:41:50 +0000
Message-ID: <140147.patch.8c619d1a1cb2@nixpkgs.nixlore.dev>
In-Reply-To: <140147@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147/commits/8c619d1a1cb2778c168106e7b1a79557c168236e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name `murmur` is deprecated and shouldn't be used anymore, as
decided by the Mumble project. Thus, replace it with its successor
`mumble-server`.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/misc/ids.nix                    |   4 +-
 nixos/modules/module-list.nix                 |   2 +-
 .../services/networking/mumble-server.nix     | 317 +++++++++++++++++
 nixos/modules/services/networking/murmur.nix  | 318 ------------------
 nixos/tests/botamusique.nix                   |   6 +-
 nixos/tests/mumble.nix                        |  18 +-
 .../networking/mumble/default.nix             |   6 +-
 pkgs/top-level/aliases.nix                    |   2 +-
 pkgs/top-level/all-packages.nix               |   8 +-
 9 files changed, 340 insertions(+), 341 deletions(-)
 create mode 100644 nixos/modules/services/networking/mumble-server.nix
 delete mode 100644 nixos/modules/services/networking/murmur.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 9d620084308b..ac4711f81bda 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -154,7 +154,7 @@ in
       #minecraft = 114; #dynamically allocated as of 2021-09-03
       vault = 115;
       # rippled = 116; #dynamically allocated as of 2021-09-18
-      murmur = 117;
+      mumble-server = 117;
       foundationdb = 118;
       newrelic = 119;
       starbound = 120;
@@ -475,7 +475,7 @@ in
       #minecraft = 114; # unused
       vault = 115;
       #ripped = 116; # unused
-      murmur = 117;
+      mumble-server = 117;
       foundationdb = 118;
       newrelic = 119;
       starbound = 120;
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9b95a97e1c7b..86df7595daae 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -805,7 +805,7 @@
   ./services/networking/mtr-exporter.nix
   ./services/networking/mullvad-vpn.nix
   ./services/networking/multipath.nix
-  ./services/networking/murmur.nix
+  ./services/networking/mumble-server.nix
   ./services/networking/mxisd.nix
   ./services/networking/namecoind.nix
   ./services/networking/nar-serve.nix
diff --git a/nixos/modules/services/networking/mumble-server.nix b/nixos/modules/services/networking/mumble-server.nix
new file mode 100644
index 000000000000..ce2878765a9f
--- /dev/null
+++ b/nixos/modules/services/networking/mumble-server.nix
@@ -0,0 +1,317 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.mumble-server;
+  forking = cfg.logFile != null;
+  configFile = pkgs.writeText "mumble-server.ini" ''
+    database=/var/lib/mumble-server/mumble-server.sqlite
+    dbDriver=QSQLITE
+
+    autobanAttempts=${toString cfg.autobanAttempts}
+    autobanTimeframe=${toString cfg.autobanTimeframe}
+    autobanTime=${toString cfg.autobanTime}
+
+    logfile=${optionalString (cfg.logFile != null) cfg.logFile}
+    ${optionalString forking "pidfile=/run/mumble-server/mumble-server.pid"}
+
+    welcometext="${cfg.welcometext}"
+    port=${toString cfg.port}
+
+    ${if cfg.hostName == "" then "" else "host="+cfg.hostName}
+    ${if cfg.password == "" then "" else "serverpassword="+cfg.password}
+
+    bandwidth=${toString cfg.bandwidth}
+    users=${toString cfg.users}
+
+    textmessagelength=${toString cfg.textMsgLength}
+    imagemessagelength=${toString cfg.imgMsgLength}
+    allowhtml=${boolToString cfg.allowHtml}
+    logdays=${toString cfg.logDays}
+    bonjour=${boolToString cfg.bonjour}
+    sendversion=${boolToString cfg.sendVersion}
+
+    ${if cfg.registerName     == "" then "" else "registerName="+cfg.registerName}
+    ${if cfg.registerPassword == "" then "" else "registerPassword="+cfg.registerPassword}
+    ${if cfg.registerUrl      == "" then "" else "registerUrl="+cfg.registerUrl}
+    ${if cfg.registerHostname == "" then "" else "registerHostname="+cfg.registerHostname}
+
+    certrequired=${boolToString cfg.clientCertRequired}
+    ${if cfg.sslCert == "" then "" else "sslCert="+cfg.sslCert}
+    ${if cfg.sslKey  == "" then "" else "sslKey="+cfg.sslKey}
+    ${if cfg.sslCa   == "" then "" else "sslCA="+cfg.sslCa}
+
+    ${cfg.extraConfig}
+  '';
+in
+{
+  imports = [
+    (mkRenamedOptionModule [ "services" "murmur" ] [ "services" "mumble-server" ])
+  ];
+
+  options = {
+    services.mumble-server = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "If enabled, start the Murmur Mumble server.";
+      };
+
+      autobanAttempts = mkOption {
+        type = types.int;
+        default = 10;
+        description = ''
+          Number of attempts a client is allowed to make in
+          <literal>autobanTimeframe</literal> seconds, before being
+          banned for <literal>autobanTime</literal>.
+        '';
+      };
+
+      autobanTimeframe = mkOption {
+        type = types.int;
+        default = 120;
+        description = ''
+          Timeframe in which a client can connect without being banned
+          for repeated attempts (in seconds).
+        '';
+      };
+
+      autobanTime = mkOption {
+        type = types.int;
+        default = 300;
+        description = "The amount of time an IP ban lasts (in seconds).";
+      };
+
+      logFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        example = "/var/log/mumble-server/mumble-server.log";
+        description = "Path to the log file for Murmur daemon. Empty means log to journald.";
+      };
+
+      welcometext = mkOption {
+        type = types.str;
+        default = "";
+        description = "Welcome message for connected clients.";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 64738;
+        description = "Ports to bind to (UDP and TCP).";
+      };
+
+      hostName = mkOption {
+        type = types.str;
+        default = "";
+        description = "Host to bind to. Defaults binding on all addresses.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.mumble-server;
+        defaultText = literalExpression "pkgs.mumble-server";
+        description = "Overridable attribute of the mumble-server package to use.";
+      };
+
+      password = mkOption {
+        type = types.str;
+        default = "";
+        description = "Required password to join server, if specified.";
+      };
+
+      bandwidth = mkOption {
+        type = types.int;
+        default = 72000;
+        description = ''
+          Maximum bandwidth (in bits per second) that clients may send
+          speech at.
+        '';
+      };
+
+      users = mkOption {
+        type = types.int;
+        default = 100;
+        description = "Maximum number of concurrent clients allowed.";
+      };
+
+      textMsgLength = mkOption {
+        type = types.int;
+        default = 5000;
+        description = "Max length of text messages. Set 0 for no limit.";
+      };
+
+      imgMsgLength = mkOption {
+        type = types.int;
+        default = 131072;
+        description = "Max length of image messages. Set 0 for no limit.";
+      };
+
+      allowHtml = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Allow HTML in client messages, comments, and channel
+          descriptions.
+        '';
+      };
+
+      logDays = mkOption {
+        type = types.int;
+        default = 31;
+        description = ''
+          How long to store RPC logs for in the database. Set 0 to
+          keep logs forever, or -1 to disable DB logging.
+        '';
+      };
+
+      bonjour = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable Bonjour auto-discovery, which allows clients over
+          your LAN to automatically discover Murmur servers.
+        '';
+      };
+
+      sendVersion = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Send Murmur version in UDP response.";
+      };
+
+      registerName = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          Public server registration name, and also the name of the
+          Root channel. Even if you don't publicly register your
+          server, you probably still want to set this.
+        '';
+      };
+
+      registerPassword = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          Public server registry password, used authenticate your
+          server to the registry to prevent impersonation; required for
+          subsequent registry updates.
+        '';
+      };
+
+      registerUrl = mkOption {
+        type = types.str;
+        default = "";
+        description = "URL website for your server.";
+      };
+
+      registerHostname = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          DNS hostname where your server can be reached. This is only
+          needed if you want your server to be accessed by its
+          hostname and not IP - but the name *must* resolve on the
+          internet properly.
+        '';
+      };
+
+      clientCertRequired = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Require clients to authenticate via certificates.";
+      };
+
+      sslCert = mkOption {
+        type = types.str;
+        default = "";
+        description = "Path to your SSL certificate.";
+      };
+
+      sslKey = mkOption {
+        type = types.str;
+        default = "";
+        description = "Path to your SSL key.";
+      };
+
+      sslCa = mkOption {
+        type = types.str;
+        default = "";
+        description = "Path to your SSL CA certificate.";
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = "Extra configuration to put into mumble-server.ini.";
+      };
+
+      environmentFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        example = "/var/lib/mumble-server/mumble-server.env";
+        description = ''
+          Environment file as defined in <citerefentry>
+          <refentrytitle>systemd.exec</refentrytitle><manvolnum>5</manvolnum>
+          </citerefentry>.
+
+          Secrets may be passed to the service without adding them to the world-readable
+          Nix store, by specifying placeholder variables as the option value in Nix and
+          setting these variables accordingly in the environment file.
+
+          <programlisting>
+            # snippet of related mumble-server config
+            services.mumble-server.password = "$MURMURD_PASSWORD";
+          </programlisting>
+
+          <programlisting>
+            # content of the environment file
+            MURMURD_PASSWORD=verysecretpassword
+          </programlisting>
+
+          Note that this file needs to be available on the host on which
+          <literal>mumble-server</literal> is running.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users.mumble-server = {
+      description     = "Murmur Service user";
+      home            = "/var/lib/mumble-server";
+      createHome      = true;
+      uid             = config.ids.uids.mumble-server;
+      group           = "mumble-server";
+    };
+    users.groups.mumble-server = {
+      gid             = config.ids.gids.mumble-server;
+    };
+
+    systemd.services.mumble-server = {
+      description = "Murmur Chat Service";
+      wantedBy    = [ "multi-user.target" ];
+      after       = [ "network-online.target" ];
+      preStart    = ''
+        ${pkgs.envsubst}/bin/envsubst \
+          -o /run/mumble-server/mumble-server.ini \
+          -i ${configFile}
+      '';
+
+      serviceConfig = {
+        # mumble-server doesn't fork when logging to the console.
+        Type = if forking then "forking" else "simple";
+        PIDFile = mkIf forking "/run/mumble-server/mumble-server.pid";
+        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        ExecStart = "${cfg.package}/bin/mumble-server -ini /run/mumble-server/mumble-server.ini";
+        Restart = "always";
+        RuntimeDirectory = "mumble-server";
+        RuntimeDirectoryMode = "0700";
+        User = "mumble-server";
+        Group = "mumble-server";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
deleted file mode 100644
index 06ec04dbbf16..000000000000
--- a/nixos/modules/services/networking/murmur.nix
+++ /dev/null
@@ -1,318 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.murmur;
-  forking = cfg.logFile != null;
-  configFile = pkgs.writeText "murmurd.ini" ''
-    database=/var/lib/murmur/murmur.sqlite
-    dbDriver=QSQLITE
-
-    autobanAttempts=${toString cfg.autobanAttempts}
-    autobanTimeframe=${toString cfg.autobanTimeframe}
-    autobanTime=${toString cfg.autobanTime}
-
-    logfile=${optionalString (cfg.logFile != null) cfg.logFile}
-    ${optionalString forking "pidfile=/run/murmur/murmurd.pid"}
-
-    welcometext="${cfg.welcometext}"
-    port=${toString cfg.port}
-
-    ${if cfg.hostName == "" then "" else "host="+cfg.hostName}
-    ${if cfg.password == "" then "" else "serverpassword="+cfg.password}
-
-    bandwidth=${toString cfg.bandwidth}
-    users=${toString cfg.users}
-
-    textmessagelength=${toString cfg.textMsgLength}
-    imagemessagelength=${toString cfg.imgMsgLength}
-    allowhtml=${boolToString cfg.allowHtml}
-    logdays=${toString cfg.logDays}
-    bonjour=${boolToString cfg.bonjour}
-    sendversion=${boolToString cfg.sendVersion}
-
-    ${if cfg.registerName     == "" then "" else "registerName="+cfg.registerName}
-    ${if cfg.registerPassword == "" then "" else "registerPassword="+cfg.registerPassword}
-    ${if cfg.registerUrl      == "" then "" else "registerUrl="+cfg.registerUrl}
-    ${if cfg.registerHostname == "" then "" else "registerHostname="+cfg.registerHostname}
-
-    certrequired=${boolToString cfg.clientCertRequired}
-    ${if cfg.sslCert == "" then "" else "sslCert="+cfg.sslCert}
-    ${if cfg.sslKey  == "" then "" else "sslKey="+cfg.sslKey}
-    ${if cfg.sslCa   == "" then "" else "sslCA="+cfg.sslCa}
-
-    ${cfg.extraConfig}
-  '';
-in
-{
-  imports = [
-    (mkRenamedOptionModule [ "services" "murmur" "welcome" ] [ "services" "murmur" "welcometext" ])
-    (mkRemovedOptionModule [ "services" "murmur" "pidfile" ] "Hardcoded to /run/murmur/murmurd.pid now")
-  ];
-
-  options = {
-    services.murmur = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "If enabled, start the Murmur Mumble server.";
-      };
-
-      autobanAttempts = mkOption {
-        type = types.int;
-        default = 10;
-        description = ''
-          Number of attempts a client is allowed to make in
-          <literal>autobanTimeframe</literal> seconds, before being
-          banned for <literal>autobanTime</literal>.
-        '';
-      };
-
-      autobanTimeframe = mkOption {
-        type = types.int;
-        default = 120;
-        description = ''
-          Timeframe in which a client can connect without being banned
-          for repeated attempts (in seconds).
-        '';
-      };
-
-      autobanTime = mkOption {
-        type = types.int;
-        default = 300;
-        description = "The amount of time an IP ban lasts (in seconds).";
-      };
-
-      logFile = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        example = "/var/log/murmur/murmurd.log";
-        description = "Path to the log file for Murmur daemon. Empty means log to journald.";
-      };
-
-      welcometext = mkOption {
-        type = types.str;
-        default = "";
-        description = "Welcome message for connected clients.";
-      };
-
-      port = mkOption {
-        type = types.port;
-        default = 64738;
-        description = "Ports to bind to (UDP and TCP).";
-      };
-
-      hostName = mkOption {
-        type = types.str;
-        default = "";
-        description = "Host to bind to. Defaults binding on all addresses.";
-      };
-
-      package = mkOption {
-        type = types.package;
-        default = pkgs.murmur;
-        defaultText = literalExpression "pkgs.murmur";
-        description = "Overridable attribute of the murmur package to use.";
-      };
-
-      password = mkOption {
-        type = types.str;
-        default = "";
-        description = "Required password to join server, if specified.";
-      };
-
-      bandwidth = mkOption {
-        type = types.int;
-        default = 72000;
-        description = ''
-          Maximum bandwidth (in bits per second) that clients may send
-          speech at.
-        '';
-      };
-
-      users = mkOption {
-        type = types.int;
-        default = 100;
-        description = "Maximum number of concurrent clients allowed.";
-      };
-
-      textMsgLength = mkOption {
-        type = types.int;
-        default = 5000;
-        description = "Max length of text messages. Set 0 for no limit.";
-      };
-
-      imgMsgLength = mkOption {
-        type = types.int;
-        default = 131072;
-        description = "Max length of image messages. Set 0 for no limit.";
-      };
-
-      allowHtml = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Allow HTML in client messages, comments, and channel
-          descriptions.
-        '';
-      };
-
-      logDays = mkOption {
-        type = types.int;
-        default = 31;
-        description = ''
-          How long to store RPC logs for in the database. Set 0 to
-          keep logs forever, or -1 to disable DB logging.
-        '';
-      };
-
-      bonjour = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable Bonjour auto-discovery, which allows clients over
-          your LAN to automatically discover Murmur servers.
-        '';
-      };
-
-      sendVersion = mkOption {
-        type = types.bool;
-        default = true;
-        description = "Send Murmur version in UDP response.";
-      };
-
-      registerName = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          Public server registration name, and also the name of the
-          Root channel. Even if you don't publicly register your
-          server, you probably still want to set this.
-        '';
-      };
-
-      registerPassword = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          Public server registry password, used authenticate your
-          server to the registry to prevent impersonation; required for
-          subsequent registry updates.
-        '';
-      };
-
-      registerUrl = mkOption {
-        type = types.str;
-        default = "";
-        description = "URL website for your server.";
-      };
-
-      registerHostname = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          DNS hostname where your server can be reached. This is only
-          needed if you want your server to be accessed by its
-          hostname and not IP - but the name *must* resolve on the
-          internet properly.
-        '';
-      };
-
-      clientCertRequired = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Require clients to authenticate via certificates.";
-      };
-
-      sslCert = mkOption {
-        type = types.str;
-        default = "";
-        description = "Path to your SSL certificate.";
-      };
-
-      sslKey = mkOption {
-        type = types.str;
-        default = "";
-        description = "Path to your SSL key.";
-      };
-
-      sslCa = mkOption {
-        type = types.str;
-        default = "";
-        description = "Path to your SSL CA certificate.";
-      };
-
-      extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = "Extra configuration to put into murmur.ini.";
-      };
-
-      environmentFile = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        example = "/var/lib/murmur/murmurd.env";
-        description = ''
-          Environment file as defined in <citerefentry>
-          <refentrytitle>systemd.exec</refentrytitle><manvolnum>5</manvolnum>
-          </citerefentry>.
-
-          Secrets may be passed to the service without adding them to the world-readable
-          Nix store, by specifying placeholder variables as the option value in Nix and
-          setting these variables accordingly in the environment file.
-
-          <programlisting>
-            # snippet of murmur-related config
-            services.murmur.password = "$MURMURD_PASSWORD";
-          </programlisting>
-
-          <programlisting>
-            # content of the environment file
-            MURMURD_PASSWORD=verysecretpassword
-          </programlisting>
-
-          Note that this file needs to be available on the host on which
-          <literal>murmur</literal> is running.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    users.users.murmur = {
-      description     = "Murmur Service user";
-      home            = "/var/lib/murmur";
-      createHome      = true;
-      uid             = config.ids.uids.murmur;
-      group           = "murmur";
-    };
-    users.groups.murmur = {
-      gid             = config.ids.gids.murmur;
-    };
-
-    systemd.services.murmur = {
-      description = "Murmur Chat Service";
-      wantedBy    = [ "multi-user.target" ];
-      after       = [ "network-online.target" ];
-      preStart    = ''
-        ${pkgs.envsubst}/bin/envsubst \
-          -o /run/murmur/murmurd.ini \
-          -i ${configFile}
-      '';
-
-      serviceConfig = {
-        # murmurd doesn't fork when logging to the console.
-        Type = if forking then "forking" else "simple";
-        PIDFile = mkIf forking "/run/murmur/murmurd.pid";
-        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
-        ExecStart = "${cfg.package}/bin/mumble-server -ini /run/murmur/murmurd.ini";
-        Restart = "always";
-        RuntimeDirectory = "murmur";
-        RuntimeDirectoryMode = "0700";
-        User = "murmur";
-        Group = "murmur";
-      };
-    };
-  };
-}
diff --git a/nixos/tests/botamusique.nix b/nixos/tests/botamusique.nix
index ccb105dc142f..a0cba0c08163 100644
--- a/nixos/tests/botamusique.nix
+++ b/nixos/tests/botamusique.nix
@@ -6,7 +6,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
 
   nodes = {
     machine = { config, ... }: {
-      services.murmur = {
+      services.mumble-server = {
         enable = true;
         registerName = "NixOS tests";
       };
@@ -29,13 +29,13 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
   testScript = ''
     start_all()
 
-    machine.wait_for_unit("murmur.service")
+    machine.wait_for_unit("mumble-server.service")
     machine.wait_for_unit("botamusique.service")
 
     machine.sleep(10)
 
     machine.wait_until_succeeds(
-        "journalctl -u murmur.service -e | grep -q '<1:botamusique(-1)> Authenticated'"
+        "journalctl -u mumble-server.service -e | grep -q '<1:botamusique(-1)> Authenticated'"
     )
 
     with subtest("Check systemd hardening"):
diff --git a/nixos/tests/mumble.nix b/nixos/tests/mumble.nix
index 2b5cc20163bc..969fe39eb065 100644
--- a/nixos/tests/mumble.nix
+++ b/nixos/tests/mumble.nix
@@ -7,7 +7,7 @@ let
   };
 
   # outside of tests, this file should obviously not come from the nix store
-  envFile = pkgs.writeText "nixos-test-mumble-murmurd.env" ''
+  envFile = pkgs.writeText "nixos-test-mumble-server.env" ''
     MURMURD_PASSWORD=testpassword
   '';
 
@@ -20,11 +20,11 @@ in
 
   nodes = {
     server = { config, ... }: {
-      services.murmur.enable = true;
-      services.murmur.registerName = "NixOS tests";
-      services.murmur.password = "$MURMURD_PASSWORD";
-      services.murmur.environmentFile = envFile;
-      networking.firewall.allowedTCPPorts = [ config.services.murmur.port ];
+      services.mumble-server.enable = true;
+      services.mumble-server.registerName = "NixOS tests";
+      services.mumble-server.password = "$MURMURD_PASSWORD";
+      services.mumble-server.environmentFile = envFile;
+      networking.firewall.allowedTCPPorts = [ config.services.mumble-server.port ];
     };
 
     client1 = client;
@@ -34,7 +34,7 @@ in
   testScript = ''
     start_all()
 
-    server.wait_for_unit("murmur.service")
+    server.wait_for_unit("mumble-server.service")
     client1.wait_for_x()
     client2.wait_for_x()
 
@@ -72,10 +72,10 @@ in
 
     # Find clients in logs
     server.wait_until_succeeds(
-        "journalctl -eu murmur -o cat | grep -q 'client1.\+Authenticated'"
+        "journalctl -eu mumble-server -o cat | grep -q 'client1.\+Authenticated'"
     )
     server.wait_until_succeeds(
-        "journalctl -eu murmur -o cat | grep -q 'client2.\+Authenticated'"
+        "journalctl -eu mumble-server -o cat | grep -q 'client2.\+Authenticated'"
     )
 
     server.sleep(5)  # wait to get screenshot
diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 2208493e6bed..9d0216c3de49 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -80,7 +80,7 @@ let
   } source;
 
   server = source: generic {
-    type = "murmur";
+    type = "mumble-server";
 
     configureFlags = [
       "-D client=OFF"
@@ -110,6 +110,6 @@ let
     };
   };
 in {
-  mumble  = client source;
-  murmur  = server source;
+  mumble = client source;
+  mumble-server = server source;
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ce15342507c9..5ee8950e7784 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1182,7 +1182,7 @@ mapAliases ({
     ocamlPackages_latest;
 
   mumble_git = pkgs.mumble; # added 2019-08-01
-  murmur_git = pkgs.murmur; # added 2019-08-01
+  mumble-server_git = pkgs.mumble-server; # added 2019-08-01
   zabbix44 = throw "zabbix44: Zabbix 4.4 is end of life, see https://www.zabbix.com/documentation/current/manual/installation/upgrade_notes_500 for details on upgrading to Zabbix 5.0."; # added 2020-08-17
 
   # added 2019-09-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e9209e1917a..f1ee830e7cf8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27683,12 +27683,12 @@ with pkgs;
 
   multimon-ng = callPackage ../applications/radio/multimon-ng { };
 
-  murmur = (callPackages ../applications/networking/mumble {
+  mumble-server = (callPackages ../applications/networking/mumble {
       avahi = avahi-compat;
       pulseSupport = config.pulseaudio or false;
-      iceSupport = config.murmur.iceSupport or true;
-      grpcSupport = config.murmur.grpcSupport or true;
-    }).murmur;
+      iceSupport = config.mumble-server.iceSupport or true;
+      grpcSupport = config.mumble-server.grpcSupport or true;
+    }).mumble-server;
 
   mumble = (callPackages ../applications/networking/mumble {
       avahi = avahi-compat;
