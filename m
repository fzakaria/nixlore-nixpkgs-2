From: "Lucas Savva" <lucas@m1cr0man.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/acme: Add proper nginx/httpd config reload checks
Date: Fri, 19 Jun 2020 19:40:23 +0000
Message-ID: <91121.patch.61dbf4bf8950@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121/commits/61dbf4bf8950c7e3cfeab07ad33cdb00d6a0525d
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing of certs failed randomly when the web server was still
returning old certs even after the reload was "complete". This was
because the reload commands send process signals and do not wait
for the worker processes to restart. This commit adds log watchers
which wait for the worker processes to be restarted.
---
 .../web-servers/apache-httpd/default.nix      |  2 +-
 nixos/tests/acme.nix                          | 38 +++++++++++++++----
 2 files changed, 32 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 90ea75dfa342..6dd1c85132c9 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -795,7 +795,7 @@ in
         Type = "oneshot";
         TimeoutSec = 60;
         ExecCondition = "/run/current-system/systemd/bin/systemctl -q is-active httpd.service";
-        ExecStartPre = "${pkg}/bin/apachectl configtest";
+        ExecStartPre = "${pkg}/bin/httpd -f ${httpdConf} -t";
         ExecStart = "/run/current-system/systemd/bin/systemctl reload httpd.service";
       };
     };
diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 37e82993b4e3..c71e2bc3ca36 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -62,8 +62,11 @@ in import ./make-test-python.nix ({ lib, ... }: {
       # OpenSSL will be used for more thorough certificate validation
       environment.systemPackages = [ pkgs.openssl ];
 
-      # First tests configure a basic cert and run a bunch of openssl checks
+      # Set log level to info so that we can see when the service is reloaded
       services.nginx.enable = true;
+      services.nginx.logError = "stderr info";
+
+      # First tests configure a basic cert and run a bunch of openssl checks
       services.nginx.virtualHosts."a.example.test" = (vhostBase pkgs) // {
         enableACME = true;
       };
@@ -178,6 +181,23 @@ in import ./make-test-python.nix ({ lib, ... }: {
           )
 
 
+      # In order to determine if a config reload has finished, we need to watch
+      # the log files for the relevant lines
+      def wait_httpd_reload(node):
+          # Check for SIGUSER received
+          node.succeed("( tail -n3 -f /var/log/httpd/error.log & ) | grep -q AH00493")
+          # Check for service restart. This line also occurs when the service is started,
+          # hence the above check is necessary too.
+          node.succeed("( tail -n1 -f /var/log/httpd/error.log & ) | grep -q AH00094")
+
+
+      def wait_nginx_reload(node):
+          # Check for SIGHUP received
+          node.succeed("( journalctl -fu nginx -n18 & ) | grep -q SIGHUP")
+          # Check for SIGCHLD from killed worker processes
+          node.succeed("( journalctl -fu nginx -n10 & ) | grep -q SIGCHLD")
+
+
       # Ensures the issuer of our cert matches the chain
       # and matches the issuer we expect it to be.
       # It's a good validation to ensure the cert.pem and fullchain.pem
@@ -241,6 +261,7 @@ in import ./make-test-python.nix ({ lib, ... }: {
 
       with subtest("Can request certificate with HTTPS-01 challenge"):
           webserver.wait_for_unit("acme-finished-a.example.test.target")
+          wait_nginx_reload(webserver)
           check_fullchain(webserver, "a.example.test")
           check_issuer(webserver, "a.example.test", "pebble")
           check_connection(client, "a.example.test")
@@ -252,19 +273,18 @@ in import ./make-test-python.nix ({ lib, ... }: {
           check_issuer(webserver, "a.example.test", "minica")
           # Will succeed if nginx can load the certs
           webserver.succeed("systemctl start nginx-config-reload.service")
+          wait_nginx_reload(webserver)
 
       with subtest("Can reload nginx when timer triggers renewal"):
-          # These syncs are required because of weird scenarios where the cert files
-          # were not actually changed when the checks run.
-          webserver.succeed("sync")
           webserver.succeed("systemctl start test-renew-nginx.target")
-          webserver.succeed("sync")
+          wait_nginx_reload(webserver)
           check_issuer(webserver, "a.example.test", "pebble")
           check_connection(client, "a.example.test")
 
       with subtest("Can reload web server when cert configuration changes"):
           switch_to(webserver, "cert-change")
           webserver.wait_for_unit("acme-finished-a.example.test.target")
+          wait_nginx_reload(webserver)
           client.succeed(
               """openssl s_client -CAfile /tmp/ca.crt -connect a.example.test:443 < /dev/null \
                 | openssl x509 -noout -text | grep -i Public-Key | grep 384
@@ -274,12 +294,14 @@ in import ./make-test-python.nix ({ lib, ... }: {
       with subtest("Can request certificate with HTTPS-01 when nginx startup is delayed"):
           switch_to(webserver, "slow-startup")
           webserver.wait_for_unit("acme-finished-slow.example.com.target")
+          wait_nginx_reload(webserver)
           check_issuer(webserver, "slow.example.com", "pebble")
           check_connection(client, "slow.example.com")
 
       with subtest("Can request certificate for vhost + aliases (nginx)"):
           switch_to(webserver, "nginx-aliases")
           webserver.wait_for_unit("acme-finished-a.example.test.target")
+          wait_nginx_reload(webserver)
           check_issuer(webserver, "a.example.test", "pebble")
           check_connection(client, "a.example.test")
           check_connection(client, "b.example.test")
@@ -287,6 +309,7 @@ in import ./make-test-python.nix ({ lib, ... }: {
       with subtest("Can request certificates for vhost + aliases (apache-httpd)"):
           switch_to(webserver, "httpd-aliases")
           webserver.wait_for_unit("acme-finished-c.example.test.target")
+          wait_httpd_reload(webserver)
           check_issuer(webserver, "c.example.test", "pebble")
           check_connection(client, "c.example.test")
           check_connection(client, "d.example.test")
@@ -295,17 +318,18 @@ in import ./make-test-python.nix ({ lib, ... }: {
           # Switch to selfsigned first
           webserver.succeed("systemctl clean acme-c.example.test.service --what=state")
           webserver.succeed("systemctl start acme-selfsigned-c.example.test.service")
-          webserver.succeed("sync")
+          wait_httpd_reload(webserver)
           check_issuer(webserver, "c.example.test", "minica")
           webserver.succeed("systemctl start httpd-config-reload.service")
           webserver.succeed("systemctl start test-renew-httpd.target")
-          webserver.succeed("sync")
+          wait_httpd_reload(webserver)
           check_issuer(webserver, "c.example.test", "pebble")
           check_connection(client, "c.example.test")
 
       with subtest("Can request wildcard certificates using DNS-01 challenge"):
           switch_to(webserver, "dns-01")
           webserver.wait_for_unit("acme-finished-example.test.target")
+          wait_nginx_reload(webserver)
           check_issuer(webserver, "example.test", "pebble")
           check_connection(client, "dns.example.test")
     '';
