From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/tests/gitea: check gitea with use nginx web-server
Date: Fri, 24 Feb 2023 13:09:53 +0000
Message-ID: <218020.patch.7ba68dcf91fc@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020/commits/7ba68dcf91fc3e7361ff19e89b7629c8ba825725
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitea.nix | 81 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 60 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index f7fc40f08cc7..a2b37166b63c 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -23,6 +23,9 @@ let
     -----END PGP PRIVATE KEY BLOCK-----
   '';
   signingPrivateKeyId = "4D642DE8B678C79D";
+  hosts = nodes: ''
+    ${nodes.server.networking.primaryIPAddress} gitea.test
+  '';
 
   supportedDbTypes = [
     "mysql"
@@ -40,18 +43,32 @@ let
 
       nodes = {
         server =
-          { config, pkgs, ... }:
+          {
+            nodes,
+            pkgs,
+            ...
+          }:
           {
             virtualisation.memorySize = 2047;
+            networking.extraHosts = hosts nodes;
+            networking.firewall.allowedTCPPorts = [ 80 ];
             services.gitea = {
               enable = true;
               database = { inherit type; };
               package = giteaPackage;
+              configureNginx = true;
               metricsTokenFile = (pkgs.writeText "metrics_secret" "fakesecret").outPath;
-              settings.service.DISABLE_REGISTRATION = true;
-              settings."repository.signing".SIGNING_KEY = signingPrivateKeyId;
-              settings.actions.ENABLED = true;
-              settings.metrics.ENABLED = true;
+              settings = {
+                "repository.signing".SIGNING_KEY = signingPrivateKeyId;
+                actions.ENABLED = true;
+                metrics.ENABLED = true;
+                picture.DISABLE_GRAVATAR = true;
+                server = {
+                  DOMAIN = "gitea.test";
+                  ROOT_URL = "http://gitea.test";
+                };
+                service.DISABLE_REGISTRATION = true;
+              };
             };
             environment.systemPackages = [
               giteaPackage
@@ -66,7 +83,7 @@ let
               configuration.services.gitea-actions-runner.instances."test" = {
                 enable = true;
                 name = "ci";
-                url = "http://localhost:3000";
+                url = "http://gitea.test";
                 labels = [
                   # don't require docker/podman
                   "native:host"
@@ -76,14 +93,27 @@ let
             };
           };
         client1 =
-          { config, pkgs, ... }:
+          {
+            nodes,
+            pkgs,
+            ...
+          }:
           {
             environment.systemPackages = [ pkgs.git ];
+            networking.extraHosts = hosts nodes;
           };
         client2 =
-          { config, pkgs, ... }:
           {
-            environment.systemPackages = [ pkgs.git ];
+            nodes,
+            pkgs,
+            ...
+          }:
+          {
+            environment.systemPackages = with pkgs; [
+              git
+              jq
+            ];
+            networking.extraHosts = hosts nodes;
           };
       };
 
@@ -95,7 +125,7 @@ let
         in
         ''
           GIT_SSH_COMMAND = "ssh -i $HOME/.ssh/privk -o StrictHostKeyChecking=no"
-          REPO = "gitea@server:test/repo"
+          REPO = "gitea@gitea.test:test/repo"
           PRIVK = "${snakeOilPrivateKey}"
 
           start_all()
@@ -107,47 +137,48 @@ let
           client1.succeed("git -C /tmp/repo init")
           client1.succeed("echo hello world > /tmp/repo/testfile")
           client1.succeed("git -C /tmp/repo add .")
-          client1.succeed("git config --global user.email test@localhost")
+          client1.succeed("git config --global user.email test@gitea.test")
           client1.succeed("git config --global user.name test")
           client1.succeed("git -C /tmp/repo commit -m 'Initial import'")
           client1.succeed(f"git -C /tmp/repo remote add origin {REPO}")
 
           server.wait_for_unit("gitea.service")
-          server.wait_for_open_port(3000)
           server.wait_for_open_port(22)
-          server.succeed("curl --fail http://localhost:3000/")
+          server.wait_for_open_port(80)
+          server.wait_for_file("/run/gitea/gitea.sock")
+          server.succeed("curl --fail http://gitea.test/")
 
           server.succeed(
               "su -l gitea -c 'gpg --homedir /var/lib/gitea/data/home/.gnupg "
               + "--import ${toString (pkgs.writeText "gitea.key" signingPrivateKey)}'"
           )
 
-          assert "BEGIN PGP PUBLIC KEY BLOCK" in server.succeed("curl http://localhost:3000/api/v1/signing-key.gpg")
+          assert "BEGIN PGP PUBLIC KEY BLOCK" in server.succeed("curl http://gitea.test/api/v1/signing-key.gpg")
 
           server.succeed(
-              "curl --fail http://localhost:3000/user/sign_up | grep 'Registration is disabled. "
+              "curl --fail http://gitea.test/user/sign_up | grep 'Registration is disabled. "
               + "Please contact your site administrator.'"
           )
           server.succeed(
               "su -l gitea -c 'GITEA_WORK_DIR=/var/lib/gitea gitea admin user create "
-              + "--username test --password totallysafe --email test@localhost'"
+              + "--username test --password totallysafe --email test@gitea.test'"
           )
 
           api_token = server.succeed(
-              "curl --fail -X POST http://test:totallysafe@localhost:3000/api/v1/users/test/tokens "
+              "curl --fail -X POST http://test:totallysafe@gitea.test/api/v1/users/test/tokens "
               + "-H 'Accept: application/json' -H 'Content-Type: application/json' -d "
               + "'{\"name\":\"token\",\"scopes\":[\"all\"]}' | jq '.sha1' | xargs echo -n"
           )
 
           server.succeed(
-              "curl --fail -X POST http://localhost:3000/api/v1/user/repos "
+              "curl --fail -X POST http://gitea.test/api/v1/user/repos "
               + "-H 'Accept: application/json' -H 'Content-Type: application/json' "
               + f"-H 'Authorization: token {api_token}'"
               + ' -d \'{"auto_init":false, "description":"string", "license":"mit", "name":"repo", "private":false}\'''
           )
 
           server.succeed(
-              "curl --fail -X POST http://localhost:3000/api/v1/user/keys "
+              "curl --fail -X POST http://gitea.test/api/v1/user/keys "
               + "-H 'Accept: application/json' -H 'Content-Type: application/json' "
               + f"-H 'Authorization: token {api_token}'"
               + ' -d \'{"key":"${snakeOilPublicKey}","read_only":true,"title":"SSH"}\'''
@@ -163,15 +194,23 @@ let
           client2.succeed(f"GIT_SSH_COMMAND='{GIT_SSH_COMMAND}' git clone {REPO}")
           client2.succeed('test "$(cat repo/testfile | xargs echo -n)" = "hello world"')
 
+          client1.succeed(
+              "curl --fail http://gitea.test/static/assets/img/favicon.png --output /dev/null"
+          )
+
+          client2.succeed(
+              "curl --fail $(curl http://gitea.test/api/v1/users/test 2> /dev/null | jq -r .avatar_url) --output /dev/null"
+          )
+
           server.wait_until_succeeds(
-              'test "$(curl http://localhost:3000/api/v1/repos/test/repo/commits '
+              'test "$(curl http://gitea.test/api/v1/repos/test/repo/commits '
               + '-H "Accept: application/json" | jq length)" = "1"'
           )
 
           with subtest("Testing metrics endpoint"):
               server.succeed('curl '
                              + '-H "Authorization: Bearer fakesecret" '
-                             + 'http://localhost:3000/metrics '
+                             + 'http://gitea.test/metrics '
                              + '| grep gitea_accesses')
 
           with subtest("Testing runner registration"):
