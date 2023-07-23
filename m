From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stunnel: Allow "accept" _or_ "sni" in server configs
Date: Sun, 23 Jul 2023 23:21:08 +0000
Message-ID: <245112.patch.44335b9657be@nixpkgs.nixlore.dev>
In-Reply-To: <245112@nixpkgs.nixlore.dev>
References: <245112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245112/commits/44335b9657bee1e93e8d21f2ca12e0346517ccc8
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/stunnel.nix | 16 ++---
 nixos/tests/stunnel.nix                       | 59 ++++++++++++++++++-
 2 files changed, 64 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index 996e9b225392..3c97375e60e1 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -7,9 +7,9 @@ let
   cfg = config.services.stunnel;
   yesNo = val: if val then "yes" else "no";
 
-  verifyRequiredField = type: field: n: c: {
-    assertion = hasAttr field c;
-    message =  "stunnel: \"${n}\" ${type} configuration - Field ${field} is required.";
+  verifyRequiredField = type: fields: n: c: {
+    assertion = any (field: hasAttr field c) fields;
+    message =  "stunnel: \"${n}\" ${type} configuration - Field ${concatStringsSep " or " fields} is required.";
   };
 
   verifyChainPathAssert = n: c: {
@@ -144,11 +144,11 @@ in
       })
 
       (mapAttrsToList verifyChainPathAssert cfg.clients)
-      (mapAttrsToList (verifyRequiredField "client" "accept") cfg.clients)
-      (mapAttrsToList (verifyRequiredField "client" "connect") cfg.clients)
-      (mapAttrsToList (verifyRequiredField "server" "accept") cfg.servers)
-      (mapAttrsToList (verifyRequiredField "server" "cert") cfg.servers)
-      (mapAttrsToList (verifyRequiredField "server" "connect") cfg.servers)
+      (mapAttrsToList (verifyRequiredField "client" ["accept"]) cfg.clients)
+      (mapAttrsToList (verifyRequiredField "client" ["connect"]) cfg.clients)
+      (mapAttrsToList (verifyRequiredField "server" ["accept" "sni"]) cfg.servers)
+      (mapAttrsToList (verifyRequiredField "server" ["cert"]) cfg.servers)
+      (mapAttrsToList (verifyRequiredField "server" ["connect"]) cfg.servers)
     ];
 
     environment.systemPackages = [ pkgs.stunnel ];
diff --git a/nixos/tests/stunnel.nix b/nixos/tests/stunnel.nix
index 22c087290fc7..afb2b86875db 100644
--- a/nixos/tests/stunnel.nix
+++ b/nixos/tests/stunnel.nix
@@ -38,12 +38,13 @@ let
       '';
     };
   };
-  copyCert = src: dest: filename: ''
+  copyThisCert = waitfile: serverfile: src: dest: filename: ''
     from shlex import quote
-    ${src}.wait_for_file("/test-key-and-cert.pem")
-    server_cert = ${src}.succeed("cat /test-cert.pem")
+    ${src}.wait_for_file("${waitfile}")
+    server_cert = ${src}.succeed("cat ${serverfile}")
     ${dest}.succeed("echo %s > ${filename}" % quote(server_cert))
   '';
+  copyCert = copyThisCert "/test-key-and-cert.pem" "/test-cert.pem";
 
 in {
   basicServer = makeTest {
@@ -171,4 +172,56 @@ in {
       wrongclient.succeed('[[ "$(< out)" == "" ]]')
     '';
   };
+
+  sni = makeTest {
+    name = "sni";
+
+    nodes = {
+      client = { environment.systemPackages = with pkgs; [ openssl ]; };
+      server = {
+        imports = [ makeCert serverCommon stunnelCommon ];
+        environment.etc."webroot/index.html".text = "Christine!";
+        services.stunnel.servers.phantom = {
+          sni = "https:phantom";
+          connect = 80;
+          cert = "/phantom-key-and-cert.pem";
+        };
+      system.activationScripts.create-phantom-cert = stringAfter [ "users" ] ''
+        ${pkgs.openssl}/bin/openssl req -batch -x509 -newkey rsa -nodes -out /phantom-cert.pem -keyout /phantom-key.pem -subj /CN=phantom
+        ( umask 077; cat /phantom-key.pem /phantom-cert.pem > /phantom-key-and-cert.pem )
+        chown stunnel /phantom-key.pem /phantom-key-and-cert.pem
+      '';
+      };
+    };
+
+    testScript = ''
+      start_all()
+
+      ${copyThisCert "/test-key-and-cert.pem" "/test-cert.pem" "server" "client" "/authorized-server-cert.crt"}
+      ${copyThisCert "/phantom-key-and-cert.pem" "/phantom-cert.pem" "server" "client" "/phantom-server-cert.crt"}
+      client.succeed("cat /authorized-server-cert.crt /phantom-server-cert.crt > /both-server-certs.crt")
+
+      server.wait_for_unit("simple-webserver")
+      server.wait_for_unit("stunnel")
+
+      client.succeed("curl --fail --cacert /both-server-certs.crt https://server/ > out")
+      client.succeed('[[ "$(< out)" == "Christine!" ]]')
+
+      client.succeed("curl --fail --cacert /both-server-certs.crt --connect-to phantom:443:server:443 https://phantom/ > pout")
+      client.succeed('[[ "$(< pout)" == "Christine!" ]]')
+
+      client.succeed("openssl s_client -connect server:443 < /dev/null > tls-info-0 2>&1")
+      client.succeed("openssl s_client -connect server:443 -servername server < /dev/null > tls-info-server 2>&1")
+      client.succeed("openssl s_client -connect server:443 -servername phantom < /dev/null > tls-info-phantom 2>&1")
+
+      client.succeed("grep 'CN = server' tls-info-0")
+      client.succeed("grep 'CN = server' tls-info-server")
+      client.fail("grep 'CN = server' tls-info-phantom")
+
+      client.fail("grep 'CN = phantom' tls-info-0")
+      client.fail("grep 'CN = phantom' tls-info-server")
+      client.succeed("grep 'CN = phantom' tls-info-phantom")
+    '';
+  };
+
 }
