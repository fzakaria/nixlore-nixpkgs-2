From: "Jared Beller" <jbellerb@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/pounce: init
Date: Sat, 28 Aug 2021 03:52:27 +0000
Message-ID: <136002.patch.747a95ad8015@nixpkgs.nixlore.dev>
In-Reply-To: <136002@nixpkgs.nixlore.dev>
References: <136002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136002/commits/747a95ad8015c9042a2f579e693b8cb91a48cd10
X-GitHub-Login: waves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  10 +
 .../from_md/release-notes/rl-2111.section.xml |  11 +-
 .../manual/release-notes/rl-2111.section.md   |   4 +-
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/pounce.nix  | 209 ++++++++++++++++++
 nixos/modules/services/networking/pounce.xml  |  71 ++++++
 6 files changed, 301 insertions(+), 5 deletions(-)
 create mode 100644 nixos/modules/services/networking/pounce.nix
 create mode 100644 nixos/modules/services/networking/pounce.xml

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b945ddc83c50..d97784c63534 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4897,6 +4897,16 @@
     githubId = 372912;
     name = "Justin Bedő";
   };
+  jbellerb = {
+    email = "jbellerb@vt.edu";
+    github = "jbellerb";
+    githubId = 25756846;
+    name = "Jared Beller";
+    keys = [{
+      longkeyid = "rsa4096/044B207F4820E3AE";
+      fingerprint = "0D26 C33F 8A6F 273F EFD1  CC56 044B 207F 4820 E3AE";
+    }];
+  };
   jbgi = {
     email = "jb@giraudeau.info";
     github = "jbgi";
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 1b0371a0179a..561ee22dab34 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -171,8 +171,6 @@
           <link linkend="opt-services.isso.enable">isso</link>
         </para>
       </listitem>
-    </itemizedlist>
-    <itemizedlist spacing="compact">
       <listitem>
         <para>
           <link xlink:href="https://www.navidrome.org/">navidrome</link>,
@@ -181,8 +179,6 @@
           <link linkend="opt-services.navidrome.enable">navidrome</link>.
         </para>
       </listitem>
-    </itemizedlist>
-    <itemizedlist>
       <listitem>
         <para>
           <link xlink:href="https://docs.fluidd.xyz/">fluidd</link>, a
@@ -221,6 +217,13 @@
           <link linkend="opt-services.nats.enable">services.nats</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://git.causal.agency/pounce/about/">pounce</link>,
+          a multi-client, TLS-only IRC bouncer. Available as
+          <link linkend="opt-services.pounce.enable">services.pounce</link>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-21.11-incompatibilities">
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 3df77d21d827..139131a2d6ab 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -54,7 +54,7 @@ pt-services.clipcat.enable).
 - [isso](https://posativ.org/isso/), a commenting server similar to Disqus.
   Available as [isso](#opt-services.isso.enable)
 
-* [navidrome](https://www.navidrome.org/), a personal music streaming server with
+- [navidrome](https://www.navidrome.org/), a personal music streaming server with
 subsonic-compatible api. Available as [navidrome](#opt-services.navidrome.enable).
 
 - [fluidd](https://docs.fluidd.xyz/), a Klipper web interface for managing 3d printers using moonraker. Available as [fluidd](#opt-services.fluidd.enable).
@@ -67,6 +67,8 @@ subsonic-compatible api. Available as [navidrome](#opt-services.navidrome.enable
 
 - [nats](https://nats.io/), a high performance cloud and edge messaging system. Available as [services.nats](#opt-services.nats.enable).
 
+- [pounce](https://git.causal.agency/pounce/about/), a multi-client, TLS-only IRC bouncer. Available as [services.pounce](#opt-services.pounce.enable).
+
 ## Backward Incompatibilities {#sec-release-21.11-incompatibilities}
 
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1998a309035b..812b68ff65c4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -801,6 +801,7 @@
   ./services/networking/pixiecore.nix
   ./services/networking/pleroma.nix
   ./services/networking/polipo.nix
+  ./services/networking/pounce.nix
   ./services/networking/powerdns.nix
   ./services/networking/pdns-recursor.nix
   ./services/networking/pppd.nix
diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
new file mode 100644
index 000000000000..ebe07e0238d2
--- /dev/null
+++ b/nixos/modules/services/networking/pounce.nix
@@ -0,0 +1,209 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.pounce;
+
+  defaultUser = "pounce";
+
+  settingsFormat = {
+    type = types.attrsOf (types.nullOr
+      (types.oneOf [ types.bool types.int types.str ]));
+    generate = name: value:
+      let
+        mkKeyValue = k: v:
+          if true == v then k
+          else if false == v then "#${k}"
+          else lib.generators.mkKeyValueDefault {} " = " k v;
+        mkKeyValueList = values:
+          lib.generators.toKeyValue { inherit mkKeyValue; } values;
+      in pkgs.writeText name (mkKeyValueList value);
+  };
+
+in {
+  options.services.pounce = {
+    enable = mkEnableOption "Pounce IRC bouncer with the Calico dispatcher";
+
+    user = mkOption {
+      type = types.str;
+      default = defaultUser;
+      description = ''
+        User account under which Pounce runs. If not specified, a default user
+        will be created.
+      '';
+    };
+
+    dataDir = mkOption {
+      type = types.str;
+      default = "/var/lib/pounce";
+      description = ''
+        Directory where each Pounce instance's UNIX-domain socket is stored for
+        Calico to route to. Certificates can also be stored here.
+      '';
+    };
+
+    certDir = mkOption {
+      type = types.str;
+      default = "/var/lib/pounce/certs";
+      example = "/etc/letsencrypt/live";
+      description = ''
+        Directory where each Pounce instance's TLS sertificates and private
+        keys are stored. Each instance should have a folder in the certbot
+        format: a <literal>fullchain.pem</literal> and
+        <literal>privkey.pem</literal> in a folder with the full domain name of
+        the instance (ex: <literal>libera.example.org/</literal>). Self-signed
+        certificates will be generated in this folder if
+        <option>services.pounce.generateCerts</option> is true.
+      '';
+    };
+
+    host = mkOption {
+      type = types.str;
+      default = "localhost";
+      example = "example.org";
+      description = ''
+        Base domain name for Calico to listen at. Each instance will be at a
+        subdomain of this.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 6697;
+      description = ''
+        Port for Calico to listen on.
+      '';
+    };
+
+    generateCerts = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Generate a self-signed TLS certificate in the certificate directory.
+        If you would like to use <command>certbot</command> instead, generate
+        certificates for each instance like this:
+        <literal>certbot certonly -d libera.example.org</literal>.
+      '';
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Open port in the firewall for Calico.
+      '';
+    };
+
+    timeout = mkOption {
+      type = types.ints.positive;
+      default = 1000;
+      description = ''
+        Timeout parameter (in milliseconds) for Calico to close a connection
+        if no <literal>ClientHello</literal> message is sent.
+      '';
+    };
+
+    networks = mkOption {
+      type = types.attrsOf settingsFormat.type;
+      default = {};
+      example = {
+        libera = {
+          host = "irc.libera.chat";
+          port = 6697;
+          sasl-plain = "testname:password";
+          join = "#nixos,#nixos-dev";
+        };
+      };
+      description = ''
+        Attribute set of Pounce configurations. For information on the Pounce
+        configuration format, see the
+        <link xlink:href="https://git.causal.agency/pounce/about/pounce.1">pounce(1)</link>
+        manual page.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services = mkMerge [
+      {
+        calico = {
+          wantedBy = [ "multi-user.target" ];
+          after = [ "network.target" ];
+
+          description = "Calico dispatcher for Pounce IRC bouncer.";
+
+          serviceConfig = {
+            User = cfg.user;
+            Group = cfg.user;
+            RuntimeDirectory = "pounce";
+            ExecStart = ''
+              ${pkgs.pounce}/bin/calico \
+                -H ${cfg.host} -P ${toString cfg.port} \
+                -t ${toString cfg.timeout} ${cfg.dataDir}
+            '';
+            Restart = "always";
+            ExecStartPre = ''
+              +${pkgs.bash}/bin/bash -c '\
+                mkdir -p ${cfg.dataDir} && \
+                chown ${cfg.user}:${cfg.user} ${cfg.dataDir} && \
+                chmod 700 ${cfg.dataDir}'
+            '';
+          };
+        };
+      }
+
+      (mapAttrs' (name: value: nameValuePair "pounce-${name}" {
+        wantedBy = [ "multi-user.target" ];
+        bindsTo = [ "calico.service" ];
+        after = [ "calico.service" ];
+
+        description = "Pounce IRC bouncer for the ${name} network.";
+
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.user;
+          RuntimeDirectory = "pounce";
+          ExecStart = ''
+            ${pkgs.pounce}/bin/pounce \
+              -C ${cfg.certDir}/${name}.${cfg.host}/fullchain.pem \
+              -K ${cfg.certDir}/${name}.${cfg.host}/privkey.pem \
+              -U ${cfg.dataDir} -H ${name}.${cfg.host} \
+              ${settingsFormat.generate "${name}.cfg" value}
+          '';
+          Restart = "always";
+        };
+        preStart = ''
+          mkdir -p ${cfg.certDir}/${name}.${cfg.host}
+
+          if ${boolToString cfg.generateCerts}; then
+            if [ ! -f ${cfg.certDir}/${name}.${cfg.host}/fullchain.pem ] || \
+               [ ! -f ${cfg.certDir}/${name}.${cfg.host}/privkey.pem ]; then
+              ${pkgs.libressl}/bin/openssl req -x509 -newkey rsa:4096 \
+                -out ${cfg.certDir}/${name}.${cfg.host}/fullchain.pem \
+                -keyout ${cfg.certDir}/${name}.${cfg.host}/privkey.pem \
+                -nodes -sha256 -days 36500 -subj "/CN=${name}.${cfg.host}"
+            fi
+          fi
+        '';
+      }) cfg.networks)
+    ];
+
+    users = optionalAttrs (cfg.user == defaultUser) {
+      users.${defaultUser} = {
+        group = defaultUser;
+        isSystemUser = true;
+      };
+
+      groups.${defaultUser} = { };
+    };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+    environment.systemPackages = [ pkgs.pounce ];
+  };
+
+  meta = {
+    doc = ./pounce.xml;
+    maintainers = [ lib.maintainers.jbellerb ];
+  };
+}
diff --git a/nixos/modules/services/networking/pounce.xml b/nixos/modules/services/networking/pounce.xml
new file mode 100644
index 000000000000..5936fe7fb54a
--- /dev/null
+++ b/nixos/modules/services/networking/pounce.xml
@@ -0,0 +1,71 @@
+<?xml version="1.0"?>
+
+<chapter xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="module-services-networking-pounce">
+  <title>Pounce</title>
+  <para>
+    <link xlink:href="https://git.causal.agency/pounce/about/">Pounce</link>
+    is a multi-client, TLS-only IRC bouncer. Pounce includes the
+    <link xlink:href="https://git.causal.agency/pounce/about/calico.1">Calico</link>
+    dispatcher for serving multiple networks over a single port.
+  </para>
+  <section xml:id="module-services-networking-pounce-quick-start">
+    <title>Basic Usage</title>
+    <para>
+      To support connecting to multiple networks, Pounce will always be
+      configured to serve through Calico. Due to this, each network's
+      bouncer is served at a subdomain of
+      <link linkend="opt-services.pounce.host">services.pounce.host</link>.
+    </para>
+    <para>
+      A complete list of Pounce's options is availiable in the
+      <link xlink:href="https://git.causal.agency/pounce/about/pounce.1">pounce(1)</link>
+      manual page. For additional notes about connecting to various popular
+      networks, see Pounce's
+      <link xlink:href="https://git.causal.agency/pounce/about/QUIRKS.7">QUIRKS(7)</link>
+      document.
+    </para>
+    <para>
+      Pounce must be served over TLS. By default, this module will generate a
+      self-signed certificate valid for 100 years. To disable this, set
+      <link linkend="opt-services.pounce.generateCerts">services.pounce.generateCerts</link>
+      to <literal>false</literal> and point
+      <link linkend="opt-services.pounce.certDir">services.pounce.certDir</link>
+      to a folder containing TLS certificates in the certbot format (a
+      <literal>fullchain.pem</literal> and <literal>privkey.pem</literal> in a
+      folder named the full domain name of the instance). Certificates can be
+      generated with certbot using <command>certbot certonly -d ...</command>,
+      or using NixOS's built-in ACME module.
+    </para>
+    <para>
+      Below is an example configuration which joins #nixos and #nixos-chat on
+      Libera Chat and #ascii.town on tilde.chat. The bouncer for Libera Chat can
+      be reached at <literal>libera.irc.example.org/6697</literal> and the
+      bouncer for tilde.chat is at <literal>tilde.irc.example.org/6697</literal>.
+      Libera Chat is additionally configured to connect with CertFP using a
+      certificate stored at <literal>/var/lib/pounce/certfp/libera.pem</literal>.
+      This certificate can be generated with
+      <literal>pounce -g /var/lib/pounce/certfp/libera.pem</literal>.
+      <programlisting>
+services.pounce = {
+  <link linkend="opt-services.pounce.enable">enable</link> = true;
+  <link linkend="opt-services.pounce.host">host</link> = "irc.example.org";
+  <link linkend="opt-services.pounce.openFirewall">openFirewall</link> = true;
+  <link linkend="opt-services.pounce.networks">networks</link> = {
+    libera = {
+      <link xlink:href="https://git.causal.agency/pounce/about/pounce.1#host">host</link> = "irc.libera.chat";
+      <link xlink:href="https://git.causal.agency/pounce/about/pounce.1#port">port</link> = 6697; # This is the default port. This field can be ommitted.
+      <link xlink:href="https://git.causal.agency/pounce/about/pounce.1#nick">nick</link> = "...";
+      <link xlink:href="https://git.causal.agency/pounce/about/pounce.1#client-cert">client-cert</link> = "/var/lib/pounce/certfp/libera.pem";
+      <link xlink:href="https://git.causal.agency/pounce/about/pounce.1#sasl-external">sasl-external</link> = true;
+      <link xlink:href="https://git.causal.agency/pounce/about/pounce.1#join">join</link> = "#nixos,#nixos-chat";
+    };
+    tilde = {
+      <link xlink:href="https://git.causal.agency/pounce/about/pounce.1#host">host</link> = "irc.tilde.chat";
+      <link xlink:href="https://git.causal.agency/pounce/about/pounce.1#nick">nick</link> = "...";
+      <link xlink:href="https://git.causal.agency/pounce/about/pounce.1#join">join</link> = "#ascii.town";
+    };
+  };
+};</programlisting>
+    </para>
+  </section>
+</chapter>
