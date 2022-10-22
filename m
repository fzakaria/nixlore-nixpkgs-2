From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: Remove optional adminAddr setting
Date: Sat, 22 Oct 2022 09:26:27 +0000
Message-ID: <197186.patch.0b01046ff2ce@nixpkgs.nixlore.dev>
In-Reply-To: <197186@nixpkgs.nixlore.dev>
References: <197186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197186/commits/0b01046ff2ce5fccb4254082d803b3e1e31a1146
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../administration/imperative-containers.section.xml       | 1 -
 .../manual/from_md/configuration/abstractions.section.xml  | 6 +-----
 .../manual/from_md/configuration/config-file.section.xml   | 2 --
 nixos/modules/services/monitoring/nagios.nix               | 1 -
 nixos/modules/services/web-apps/limesurvey.nix             | 2 --
 nixos/modules/services/web-apps/mediawiki.nix              | 1 -
 nixos/modules/services/web-apps/moodle.nix                 | 2 --
 nixos/modules/services/web-apps/nextcloud.xml              | 1 -
 nixos/modules/services/web-apps/wordpress.nix              | 1 -
 nixos/modules/services/web-apps/zabbix.nix                 | 2 --
 nixos/release.nix                                          | 1 -
 nixos/tests/acme.nix                                       | 3 ---
 nixos/tests/bittorrent.nix                                 | 7 +------
 nixos/tests/cjdns.nix                                      | 1 -
 nixos/tests/containers-bridge.nix                          | 2 --
 nixos/tests/containers-ip.nix                              | 5 +----
 nixos/tests/containers-portforward.nix                     | 1 -
 nixos/tests/containers-reloadable.nix                      | 1 -
 nixos/tests/ec2.nix                                        | 1 -
 nixos/tests/firewall.nix                                   | 2 --
 nixos/tests/haproxy.nix                                    | 1 -
 nixos/tests/hitch/default.nix                              | 1 -
 nixos/tests/ipv6.nix                                       | 1 -
 nixos/tests/limesurvey.nix                                 | 5 +----
 nixos/tests/mediawiki.nix                                  | 1 -
 nixos/tests/mod_perl.nix                                   | 1 -
 nixos/tests/moodle.nix                                     | 1 -
 nixos/tests/nat.nix                                        | 1 -
 nixos/tests/php/httpd.nix                                  | 1 -
 nixos/tests/php/pcre.nix                                   | 1 -
 nixos/tests/proxy.nix                                      | 2 --
 nixos/tests/upnp.nix                                       | 1 -
 nixos/tests/v2ray.nix                                      | 5 +----
 nixos/tests/wordpress.nix                                  | 1 -
 nixos/tests/yggdrasil.nix                                  | 2 --
 35 files changed, 5 insertions(+), 63 deletions(-)

diff --git a/nixos/doc/manual/from_md/administration/imperative-containers.section.xml b/nixos/doc/manual/from_md/administration/imperative-containers.section.xml
index 865fc4689398..cc2a3ac9c099 100644
--- a/nixos/doc/manual/from_md/administration/imperative-containers.section.xml
+++ b/nixos/doc/manual/from_md/administration/imperative-containers.section.xml
@@ -101,7 +101,6 @@ Linux foo 3.4.82 #1-NixOS SMP Thu Mar 20 14:44:05 UTC 2014 x86_64 GNU/Linux
   <programlisting>
 # nixos-container update foo --config '
   services.httpd.enable = true;
-  services.httpd.adminAddr = &quot;foo@example.org&quot;;
   networking.firewall.allowedTCPPorts = [ 80 ];
 '
 
diff --git a/nixos/doc/manual/from_md/configuration/abstractions.section.xml b/nixos/doc/manual/from_md/configuration/abstractions.section.xml
index c71e23e34adf..ea7653ddec4c 100644
--- a/nixos/doc/manual/from_md/configuration/abstractions.section.xml
+++ b/nixos/doc/manual/from_md/configuration/abstractions.section.xml
@@ -9,14 +9,12 @@
   services.httpd.virtualHosts =
     { &quot;blog.example.org&quot; = {
         documentRoot = &quot;/webroot/blog.example.org&quot;;
-        adminAddr = &quot;alice@example.org&quot;;
         forceSSL = true;
         enableACME = true;
         enablePHP = true;
       };
       &quot;wiki.example.org&quot; = {
         documentRoot = &quot;/webroot/wiki.example.org&quot;;
-        adminAddr = &quot;alice@example.org&quot;;
         forceSSL = true;
         enableACME = true;
         enablePHP = true;
@@ -32,8 +30,7 @@
   <programlisting language="bash">
 let
   commonConfig =
-    { adminAddr = &quot;alice@example.org&quot;;
-      forceSSL = true;
+    { forceSSL = true;
       enableACME = true;
     };
 in
@@ -80,7 +77,6 @@ in
     let
       makeVirtualHost = webroot:
         { documentRoot = webroot;
-          adminAddr = &quot;alice@example.org&quot;;
           forceSSL = true;
           enableACME = true;
         };
diff --git a/nixos/doc/manual/from_md/configuration/config-file.section.xml b/nixos/doc/manual/from_md/configuration/config-file.section.xml
index 952c6e600302..86234e37dfc0 100644
--- a/nixos/doc/manual/from_md/configuration/config-file.section.xml
+++ b/nixos/doc/manual/from_md/configuration/config-file.section.xml
@@ -25,7 +25,6 @@
 { config, pkgs, ... }:
 
 { services.httpd.enable = true;
-  services.httpd.adminAddr = &quot;alice@example.org&quot;;
   services.httpd.virtualHosts.localhost.documentRoot = &quot;/webroot&quot;;
 }
 </programlisting>
@@ -50,7 +49,6 @@
 { services = {
     httpd = {
       enable = true;
-      adminAddr = &quot;alice@example.org&quot;;
       virtualHosts = {
         localhost = {
           documentRoot = &quot;/webroot&quot;;
diff --git a/nixos/modules/services/monitoring/nagios.nix b/nixos/modules/services/monitoring/nagios.nix
index 8feff22c1182..1765b834ecb7 100644
--- a/nixos/modules/services/monitoring/nagios.nix
+++ b/nixos/modules/services/monitoring/nagios.nix
@@ -158,7 +158,6 @@ in
         type = types.submodule (import ../web-servers/apache-httpd/vhost-options.nix);
         example = literalExpression ''
           { hostName = "example.org";
-            adminAddr = "webmaster@example.org";
             enableSSL = true;
             sslServerCert = "/var/lib/acme/example.org/full.pem";
             sslServerKey = "/var/lib/acme/example.org/key.pem";
diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index f6a1b5595243..b0f073688642 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -104,7 +104,6 @@ in
       example = literalExpression ''
         {
           hostName = "survey.example.org";
-          adminAddr = "webmaster@example.org";
           forceSSL = true;
           enableACME = true;
         }
@@ -209,7 +208,6 @@ in
 
     services.httpd = {
       enable = true;
-      adminAddr = mkDefault cfg.virtualHost.adminAddr;
       extraModules = [ "proxy_fcgi" ];
       virtualHosts.${cfg.virtualHost.hostName} = mkMerge [ cfg.virtualHost {
         documentRoot = mkForce "${pkg}/share/limesurvey";
diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index e332847f5a28..9f1289683d69 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -307,7 +307,6 @@ in
         example = literalExpression ''
           {
             hostName = "mediawiki.example.org";
-            adminAddr = "webmaster@example.org";
             forceSSL = true;
             enableACME = true;
           }
diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
index dc434d0fc803..853fca8896a2 100644
--- a/nixos/modules/services/web-apps/moodle.nix
+++ b/nixos/modules/services/web-apps/moodle.nix
@@ -149,7 +149,6 @@ in
       example = literalExpression ''
         {
           hostName = "moodle.example.org";
-          adminAddr = "webmaster@example.org";
           forceSSL = true;
           enableACME = true;
         }
@@ -242,7 +241,6 @@ in
 
     services.httpd = {
       enable = true;
-      adminAddr = mkDefault cfg.virtualHost.adminAddr;
       extraModules = [ "proxy_fcgi" ];
       virtualHosts.${cfg.virtualHost.hostName} = mkMerge [ cfg.virtualHost {
         documentRoot = mkForce "${cfg.package}/share/moodle";
diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
index b46f34420a70..4c438dbb7d86 100644
--- a/nixos/modules/services/web-apps/nextcloud.xml
+++ b/nixos/modules/services/web-apps/nextcloud.xml
@@ -198,7 +198,6 @@
   };
   services.httpd = {
     <link linkend="opt-services.httpd.enable">enable</link> = true;
-    <link linkend="opt-services.httpd.adminAddr">adminAddr</link> = "webmaster@localhost";
     <link linkend="opt-services.httpd.extraModules">extraModules</link> = [ "proxy_fcgi" ];
     virtualHosts."localhost" = {
       <link linkend="opt-services.httpd.virtualHosts._name_.documentRoot">documentRoot</link> = config.services.nextcloud.package;
diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 660f1b2d7f86..043e409cadfe 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -257,7 +257,6 @@ let
           type = types.submodule (import ../web-servers/apache-httpd/vhost-options.nix);
           example = literalExpression ''
             {
-              adminAddr = "webmaster@example.org";
               forceSSL = true;
               enableACME = true;
             }
diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
index 0e43922f35de..8939fcf41db2 100644
--- a/nixos/modules/services/web-apps/zabbix.nix
+++ b/nixos/modules/services/web-apps/zabbix.nix
@@ -126,7 +126,6 @@ in
         example = literalExpression ''
           {
             hostName = "zabbix.example.org";
-            adminAddr = "webmaster@example.org";
             forceSSL = true;
             enableACME = true;
           }
@@ -205,7 +204,6 @@ in
 
     services.httpd = {
       enable = true;
-      adminAddr = mkDefault cfg.virtualHost.adminAddr;
       extraModules = [ "proxy_fcgi" ];
       virtualHosts.${cfg.virtualHost.hostName} = mkMerge [ cfg.virtualHost {
         documentRoot = mkForce "${cfg.package}/share/zabbix";
diff --git a/nixos/release.nix b/nixos/release.nix
index 919aa86a2d63..f48b64a1173e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -393,7 +393,6 @@ in rec {
     # Linux/Apache/PostgreSQL/PHP stack.
     lapp = makeClosure ({ pkgs, ... }:
       { services.httpd.enable = true;
-        services.httpd.adminAddr = "foo@example.org";
         services.httpd.enablePHP = true;
         services.postgresql.enable = true;
         services.postgresql.package = pkgs.postgresql;
diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index d540bc6ec31b..8e6928ce3f3b 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -328,9 +328,6 @@ in {
           server = "httpd";
           group = "wwwrun";
           vhostBaseData = vhostBaseHttpd;
-          extraConfig = {
-            services.httpd.adminAddr = config.security.acme.defaults.email;
-          };
         });
     };
 
diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index 11420cba9dce..be544a311c30 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -52,12 +52,7 @@ in
       # We need Apache on the tracker to serve the torrents.
       services.httpd = {
         enable = true;
-        virtualHosts = {
-          "torrentserver.org" = {
-            adminAddr = "foo@example.org";
-            documentRoot = "/tmp";
-          };
-        };
+        virtualHosts."torrentserver.org".documentRoot = "/tmp";
       };
       services.opentracker.enable = true;
     };
diff --git a/nixos/tests/cjdns.nix b/nixos/tests/cjdns.nix
index dc5f371c74d8..dd42c77c866f 100644
--- a/nixos/tests/cjdns.nix
+++ b/nixos/tests/cjdns.nix
@@ -31,7 +31,6 @@ import ./make-test-python.nix ({ pkgs, ...} : {
           services.cjdns.ETHInterface.bind = "eth1";
 
           services.httpd.enable = true;
-          services.httpd.adminAddr = "foo@example.org";
           networking.firewall.allowedTCPPorts = [ 80 ];
         };
 
diff --git a/nixos/tests/containers-bridge.nix b/nixos/tests/containers-bridge.nix
index d2e16299edaa..62ec7155cedd 100644
--- a/nixos/tests/containers-bridge.nix
+++ b/nixos/tests/containers-bridge.nix
@@ -37,7 +37,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
           localAddress6 = containerIp6;
           config =
             { services.httpd.enable = true;
-              services.httpd.adminAddr = "foo@example.org";
               networking.firewall.allowedTCPPorts = [ 80 ];
             };
         };
@@ -49,7 +48,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
           hostBridge = "br0";
           config =
             { services.httpd.enable = true;
-              services.httpd.adminAddr = "foo@example.org";
               networking.firewall.allowedTCPPorts = [ 80 ];
             };
         };
diff --git a/nixos/tests/containers-ip.nix b/nixos/tests/containers-ip.nix
index ecead5c22f75..7828a86311e6 100644
--- a/nixos/tests/containers-ip.nix
+++ b/nixos/tests/containers-ip.nix
@@ -3,10 +3,7 @@ let
     inherit hostAddress localAddress;
     privateNetwork = true;
     config = {
-      services.httpd = {
-        enable = true;
-        adminAddr = "foo@example.org";
-      };
+      services.httpd.enable = true;
       networking.firewall.allowedTCPPorts = [ 80 ];
     };
   };
diff --git a/nixos/tests/containers-portforward.nix b/nixos/tests/containers-portforward.nix
index b8c7aabc5a50..85ff22f389da 100644
--- a/nixos/tests/containers-portforward.nix
+++ b/nixos/tests/containers-portforward.nix
@@ -23,7 +23,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
           forwardPorts = [ { protocol = "tcp"; hostPort = hostPort; containerPort = containerPort; } ];
           config =
             { services.httpd.enable = true;
-              services.httpd.adminAddr = "foo@example.org";
               networking.firewall.allowedTCPPorts = [ 80 ];
             };
         };
diff --git a/nixos/tests/containers-reloadable.nix b/nixos/tests/containers-reloadable.nix
index 876e62c1da9e..037879de9382 100644
--- a/nixos/tests/containers-reloadable.nix
+++ b/nixos/tests/containers-reloadable.nix
@@ -30,7 +30,6 @@ in {
       containers.test1.config = {
         environment.etc.check.text = lib.mkForce "client_c1";
         services.httpd.enable = true;
-        services.httpd.adminAddr = "nixos@example.com";
       };
     };
     client_c2 = { lib, ... }: {
diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index aa3c2b7051f6..f861e30eb678 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -135,7 +135,6 @@ in {
 
         services.httpd = {
           enable = true;
-          adminAddr = "test@example.org";
           virtualHosts.localhost.documentRoot = "''${pkgs.valgrind.doc}/share/doc/valgrind/html";
         };
         networking.firewall.allowedTCPPorts = [ 80 ];
diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
index 5c434c1cb6d6..276e63bdb0b3 100644
--- a/nixos/tests/firewall.nix
+++ b/nixos/tests/firewall.nix
@@ -12,7 +12,6 @@ import ./make-test-python.nix ( { pkgs, ... } : {
         { networking.firewall.enable = true;
           networking.firewall.logRefusedPackets = true;
           services.httpd.enable = true;
-          services.httpd.adminAddr = "foo@example.org";
         };
 
       # Dummy configuration to check whether firewall.service will be honored
@@ -28,7 +27,6 @@ import ./make-test-python.nix ( { pkgs, ... } : {
       attacker =
         { ... }:
         { services.httpd.enable = true;
-          services.httpd.adminAddr = "foo@example.org";
           networking.firewall.enable = false;
         };
     };
diff --git a/nixos/tests/haproxy.nix b/nixos/tests/haproxy.nix
index b6ff4102fe68..e3f4b3ab0ec9 100644
--- a/nixos/tests/haproxy.nix
+++ b/nixos/tests/haproxy.nix
@@ -24,7 +24,6 @@ import ./make-test-python.nix ({ pkgs, ...}: {
         enable = true;
         virtualHosts.localhost = {
           documentRoot = pkgs.writeTextDir "index.txt" "We are all good!";
-          adminAddr = "notme@yourhost.local";
           listen = [{
             ip = "::1";
             port = 8000;
diff --git a/nixos/tests/hitch/default.nix b/nixos/tests/hitch/default.nix
index 4283b9f7dffb..6a0206c8ac5c 100644
--- a/nixos/tests/hitch/default.nix
+++ b/nixos/tests/hitch/default.nix
@@ -17,7 +17,6 @@ import ../make-test-python.nix ({ pkgs, ... }:
     services.httpd = {
       enable = true;
       virtualHosts.localhost.documentRoot = ./example;
-      adminAddr = "noone@testing.nowhere";
     };
   };
 
diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
index 75faa6f60201..a8a7a39b6f9d 100644
--- a/nixos/tests/ipv6.nix
+++ b/nixos/tests/ipv6.nix
@@ -37,7 +37,6 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
 
       server =
         { services.httpd.enable = true;
-          services.httpd.adminAddr = "foo@example.org";
           networking.firewall.allowedTCPPorts = [ 80 ];
         };
 
diff --git a/nixos/tests/limesurvey.nix b/nixos/tests/limesurvey.nix
index 9a3193991f35..b4a57409c76e 100644
--- a/nixos/tests/limesurvey.nix
+++ b/nixos/tests/limesurvey.nix
@@ -5,10 +5,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   nodes.machine = { ... }: {
     services.limesurvey = {
       enable = true;
-      virtualHost = {
-        hostName = "example.local";
-        adminAddr = "root@example.local";
-      };
+      virtualHost.hostName = "example.local";
     };
 
     # limesurvey won't work without a dot in the hostname
diff --git a/nixos/tests/mediawiki.nix b/nixos/tests/mediawiki.nix
index 7f31d6aadfa2..9d502b41e59e 100644
--- a/nixos/tests/mediawiki.nix
+++ b/nixos/tests/mediawiki.nix
@@ -6,7 +6,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     { ... }:
     { services.mediawiki.enable = true;
       services.mediawiki.virtualHost.hostName = "localhost";
-      services.mediawiki.virtualHost.adminAddr = "root@example.com";
       services.mediawiki.passwordFile = pkgs.writeText "password" "correcthorsebatterystaple";
       services.mediawiki.extensions = {
         Matomo = pkgs.fetchzip {
diff --git a/nixos/tests/mod_perl.nix b/nixos/tests/mod_perl.nix
index f29d79ea6206..85f157f808cf 100644
--- a/nixos/tests/mod_perl.nix
+++ b/nixos/tests/mod_perl.nix
@@ -8,7 +8,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
   nodes.machine = { config, lib, pkgs, ... }: {
     services.httpd = {
       enable = true;
-      adminAddr = "admin@localhost";
       virtualHosts."modperl" =
         let
           inc = pkgs.writeTextDir "ModPerlTest.pm" ''
diff --git a/nixos/tests/moodle.nix b/nixos/tests/moodle.nix
index 8fd011e0cb21..1add46992e9f 100644
--- a/nixos/tests/moodle.nix
+++ b/nixos/tests/moodle.nix
@@ -6,7 +6,6 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     { ... }:
     { services.moodle.enable = true;
       services.moodle.virtualHost.hostName = "localhost";
-      services.moodle.virtualHost.adminAddr = "root@example.com";
       services.moodle.initialPassword = "correcthorsebatterystaple";
 
       # Ensure the virtual machine has enough memory to avoid errors like:
diff --git a/nixos/tests/nat.nix b/nixos/tests/nat.nix
index 545eb46f2bf5..a94c1c9a0bd1 100644
--- a/nixos/tests/nat.nix
+++ b/nixos/tests/nat.nix
@@ -58,7 +58,6 @@ import ./make-test-python.nix ({ pkgs, lib, withFirewall, withConntrackHelpers ?
           { virtualisation.vlans = [ 2 ];
             networking.firewall.enable = false;
             services.httpd.enable = true;
-            services.httpd.adminAddr = "foo@example.org";
             services.vsftpd.enable = true;
             services.vsftpd.anonymousUser = true;
           };
diff --git a/nixos/tests/php/httpd.nix b/nixos/tests/php/httpd.nix
index b6dfbeeaed52..dd93d76b03a0 100644
--- a/nixos/tests/php/httpd.nix
+++ b/nixos/tests/php/httpd.nix
@@ -5,7 +5,6 @@ import ../make-test-python.nix ({ pkgs, lib, php, ... }: {
   nodes.machine = { config, lib, pkgs, ... }: {
     services.httpd = {
       enable = true;
-      adminAddr = "admin@phpfpm";
       virtualHosts."phpfpm" =
         let
           testdir = pkgs.writeTextDir "web/index.php" "<?php phpinfo();";
diff --git a/nixos/tests/php/pcre.nix b/nixos/tests/php/pcre.nix
index 57407477f4b8..7d6b41c14cc3 100644
--- a/nixos/tests/php/pcre.nix
+++ b/nixos/tests/php/pcre.nix
@@ -9,7 +9,6 @@ import ../make-test-python.nix ({ lib, php, ... }: {
     time.timeZone = "UTC";
     services.httpd = {
       enable = true;
-      adminAddr = "please@dont.contact";
       phpPackage = php;
       enablePHP = true;
       phpOptions = "pcre.jit = true";
diff --git a/nixos/tests/proxy.nix b/nixos/tests/proxy.nix
index f8a3d576903e..adeac9eaf1d3 100644
--- a/nixos/tests/proxy.nix
+++ b/nixos/tests/proxy.nix
@@ -4,7 +4,6 @@ let
   backend = { pkgs, ... }: {
     services.httpd = {
       enable = true;
-      adminAddr = "foo@example.org";
       virtualHosts.localhost.documentRoot = "${pkgs.valgrind.doc}/share/doc/valgrind/html";
     };
     networking.firewall.allowedTCPPorts = [ 80 ];
@@ -19,7 +18,6 @@ in {
     proxy = { nodes, ... }: {
       services.httpd = {
         enable = true;
-        adminAddr = "bar@example.org";
         extraModules = [ "proxy_balancer" "lbmethod_byrequests" ];
         extraConfig = ''
           ExtendedStatus on
diff --git a/nixos/tests/upnp.nix b/nixos/tests/upnp.nix
index 451c8607d0eb..1cca7f5ad9fc 100644
--- a/nixos/tests/upnp.nix
+++ b/nixos/tests/upnp.nix
@@ -58,7 +58,6 @@ in
           services.httpd.enable = true;
           services.httpd.virtualHosts.localhost = {
             listen = [{ ip = "*"; port = 9000; }];
-            adminAddr = "foo@example.org";
             documentRoot = "/tmp";
           };
         };
diff --git a/nixos/tests/v2ray.nix b/nixos/tests/v2ray.nix
index 9eee962c64e4..6fb3b32c4dfd 100644
--- a/nixos/tests/v2ray.nix
+++ b/nixos/tests/v2ray.nix
@@ -71,10 +71,7 @@ in {
       enable = true;
       config = v2rayConfig;
     };
-    services.httpd = {
-      enable = true;
-      adminAddr = "foo@example.org";
-    };
+    services.httpd.enable = true;
   };
 
   testScript = ''
diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
index 416a20aa7fe8..bfe396eb2b7f 100644
--- a/nixos/tests/wordpress.nix
+++ b/nixos/tests/wordpress.nix
@@ -12,7 +12,6 @@ import ./make-test-python.nix ({ pkgs, ... }:
 
   nodes = {
     wp_httpd = { ... }: {
-      services.httpd.adminAddr = "webmaster@site.local";
       services.httpd.logPerVirtualHost = true;
 
       services.wordpress.sites = {
diff --git a/nixos/tests/yggdrasil.nix b/nixos/tests/yggdrasil.nix
index b60a0e6b06cc..3e4009d8256d 100644
--- a/nixos/tests/yggdrasil.nix
+++ b/nixos/tests/yggdrasil.nix
@@ -38,7 +38,6 @@ in import ./make-test-python.nix ({ pkgs, ...} : {
           firewall.allowedTCPPorts = [ 80 12345 ];
         };
         services.httpd.enable = true;
-        services.httpd.adminAddr = "foo@example.org";
 
         services.yggdrasil = {
           enable = true;
@@ -98,7 +97,6 @@ in import ./make-test-python.nix ({ pkgs, ...} : {
               }];
             };
             services.httpd.enable = true;
-            services.httpd.adminAddr = "foo@example.org";
             networking.firewall.allowedTCPPorts = [ 80 ];
           };
         };
