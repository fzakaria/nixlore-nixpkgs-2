From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/teleirc: init
Date: Tue, 14 Dec 2021 22:03:01 +0000
Message-ID: <150771.patch.b2041b00c405@nixpkgs.nixlore.dev>
In-Reply-To: <150771@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771/commits/b2041b00c405f675f20344160c425c3e5d731620
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |   7 +
 .../manual/release-notes/rl-2211.section.md   |   1 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/teleirc.nix | 127 ++++++++++++++++++
 4 files changed, 136 insertions(+)
 create mode 100644 nixos/modules/services/networking/teleirc.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 4072a6f88c9c..2a45c3a0be94 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -142,6 +142,13 @@
           <link linkend="opt-services.persistent-evdev.enable">services.persistent-evdev</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://docs.teleirc.com/">teleirc</link>, a
+          Telegram - IRC bridge. Available at
+          <link linkend="opt-services.teleirc.bridges">services.teleirc</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://schleuder.org/">schleuder</link>, a
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 3cc06bfd3dce..55c6c54be7b7 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -59,6 +59,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 - [infnoise](https://github.com/leetronics/infnoise), a hardware True Random Number Generator dongle.
   Available as [services.infnoise](options.html#opt-services.infnoise.enable).
 - [persistent-evdev](https://github.com/aiberia/persistent-evdev), a daemon to add virtual proxy devices that mirror a physical input device but persist even if the underlying hardware is hot-plugged. Available as [services.persistent-evdev](#opt-services.persistent-evdev.enable).
+- [teleirc](https://docs.teleirc.com/), a Telegram - IRC bridge. Available at [services.teleirc](#opt-services.teleirc.bridges).
 
 - [schleuder](https://schleuder.org/), a mailing list manager with PGP support. Enable using [services.schleuder](#opt-services.schleuder.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b2ae30aa9ff2..137f381e8ad1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -938,6 +938,7 @@
   ./services/networking/tedicross.nix
   ./services/networking/tetrd.nix
   ./services/networking/teleport.nix
+  ./services/networking/teleirc.nix
   ./services/networking/thelounge.nix
   ./services/networking/tinc.nix
   ./services/networking/tinydns.nix
diff --git a/nixos/modules/services/networking/teleirc.nix b/nixos/modules/services/networking/teleirc.nix
new file mode 100644
index 000000000000..9cba48daf417
--- /dev/null
+++ b/nixos/modules/services/networking/teleirc.nix
@@ -0,0 +1,127 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.teleirc;
+
+  format = pkgs.formats.keyValue {
+    mkKeyValue = generators.mkKeyValueDefault {
+      mkValueString = v:
+        # We quote string values, or channel names will be interpreted as comments
+        if builtins.isString v
+        then "\"" + strings.escape ["\""] v + "\""
+        else generators.mkValueStringDefault {} v;
+    } "=";
+  };
+
+  bridgeOpts = { ... }: {
+    options = {
+      settings = mkOption {
+        type = format.type;
+        description = ''
+          Configuration for TeleIRC. See
+          <link xlink:href="https://docs.teleirc.com/en/latest/user/config-file-glossary/" /> and
+          <link xlink:href="https://github.com/RITlug/teleirc/blob/main/env.example" />.
+          Prefer using <option>secretsFile</option> for IRC passwords and Telegram/Imgur tokens.
+        '';
+        example = literalExpression ''
+          {
+            IRC_SERVER = "irc.libera.chat";
+            IRC_PORT = 6697;
+
+            IRC_USE_SSL = true;
+            IRC_CERT_ALLOW_EXPIRED = false;
+            IRC_CERT_ALLOW_SELFSIGNED = false;
+
+            IRC_CHANNEL = "#nixos";
+
+            IRC_BOT_NAME = "my-teleirc-bridge";
+            IRC_BOT_IDENT = "teleirc";
+
+            TELEGRAM_CHAT_ID = -1000000000000;
+          }
+        '';
+      };
+      secretsFile = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Path to a file containing secret configuration values in systemd
+          environment file format.
+          Example contents of the file:
+          <literallayout>
+          IRC_SERVER_PASSWORD="hunter2";
+          TELEIRC_TOKEN="0000000000:AAAAAAA-AAAAAAAAAAAAAAAAAAAAAAAAAAA";
+          IMGUR_CLIENT_ID="000000000000000";
+          </literallayout>
+        '';
+      };
+    };
+  };
+
+  generateUnit = name: values: nameValuePair "teleirc-${name}" {
+    description = "TeleIRC IRC-Telegram bridge - ${name}";
+    requires = [ "network-online.target" ];
+    after = [ "network-online.target" ];
+    wantedBy = [ "multi-user.target" ];
+
+    serviceConfig = {
+      ExecStart = "${pkgs.teleirc}/bin/cmd -conf '${format.generate "teleirc-${name}.env" values.settings}'";
+      User = "teleirc";
+      Restart = "always"; # https://github.com/RITlug/teleirc/issues/359
+      # Hardening
+      CapabilityBoundingSet = [ "" ];
+      DeviceAllow = [ "" ];
+      LockPersonality = true;
+      MemoryDenyWriteExecute = true;
+      NoNewPrivileges = true;
+      PrivateDevices = true;
+      PrivateTmp = true;
+      PrivateUsers = true;
+      ProcSubset = "pid";
+      ProtectClock = true;
+      ProtectControlGroups = true;
+      ProtectHome = true;
+      ProtectHostname = true;
+      ProtectKernelLogs = true;
+      ProtectKernelModules = true;
+      ProtectKernelTunables = true;
+      ProtectProc = "invisible";
+      ProtectSystem = "strict";
+      RemoveIPC = true;
+      RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
+      RestrictNamespaces = true;
+      RestrictRealtime = true;
+      RestrictSUIDSGID = true;
+      SystemCallArchitectures = "native";
+      SystemCallFilter = [ "@system-service" ];
+      UMask = "0077";
+    } // optionalAttrs (values.secretsFile != null) {
+      EnvironmentFile = values.secretsFile;
+    };
+  };
+
+in {
+  # Interface
+  options.services.teleirc = {
+    bridges = mkOption {
+      description = "TeleIRC bridges";
+      default = {};
+      type = with types; attrsOf (submodule bridgeOpts);
+    };
+  };
+
+  # Implementation
+  config = mkIf (cfg.bridges != {}) {
+    users.users.teleirc = {
+      description = "TeleIRC service user";
+      isSystemUser = true;
+      group = "teleirc";
+    };
+    users.groups.teleirc = {};
+    systemd.services = mapAttrs' generateUnit cfg.bridges;
+  };
+
+  meta.maintainers = with lib.maintainers; [ fgaz ];
+}
