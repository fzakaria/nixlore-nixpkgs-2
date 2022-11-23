From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] nixos/sourcehut: test basic functionality
Date: Wed, 23 Nov 2022 23:01:58 +0000
Message-ID: <202608.patch.9254021571c9@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608/commits/9254021571c960a8512601ebd4cc3d1e942ec491
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sourcehut.nix | 164 +++++++++++++++++++++++++++++++++++---
 1 file changed, 155 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/sourcehut.nix b/nixos/tests/sourcehut.nix
index d52fbddd20f3..53befba1586c 100644
--- a/nixos/tests/sourcehut.nix
+++ b/nixos/tests/sourcehut.nix
@@ -11,6 +11,24 @@ let
     install -D -t $out key.pem cert.pem
   '';
 
+  manifest = pkgs.writeText "manifest" ''
+    image: nixos/unstable
+    tasks:
+      - build: |
+          cp /etc/os-release .
+          echo test
+    '';
+
+  ticket = pkgs.writeText "ticket" ''
+    From: submitter@example.com
+    To: ~user/testtracker@todo.${domain}
+    Subject: This project sucks
+
+    foo bar bazticket
+  '';
+
+  token = "ANDNW2UAAAAAAAAEdXNlclc5Q2euPAZAYLZXiCx+8Vl0Tlq9y0IfE1G3HzvCa7Yp";
+
   images = {
     nixos.unstable.x86_64 =
       let
@@ -35,7 +53,8 @@ let
           };
 
           security.sudo.wheelNeedsPassword = false;
-          nix.trustedUsers = [ "root" "build" ];
+          nix.settings.trusted-users = [ "root" "build" ];
+          system.stateVersion = config.system.nixos.release;
           documentation.nixos.enable = false;
 
           # builds.sr.ht-image-specific network settings
@@ -122,20 +141,34 @@ in
   nodes.machine = { config, pkgs, nodes, ... }: {
     # buildsrht needs space
     virtualisation.diskSize = 4 * 1024;
-    virtualisation.memorySize = 2 * 1024;
+    virtualisation.memorySize = 4 * 1024;
+    virtualisation.qemu.options = [ "-cpu" "max" "-smp" "2"];
+
     networking.domain = domain;
     networking.extraHosts = ''
       ${config.networking.primaryIPAddress} builds.${domain}
       ${config.networking.primaryIPAddress} git.${domain}
       ${config.networking.primaryIPAddress} meta.${domain}
+      ${config.networking.primaryIPAddress} hg.${domain}
+      ${config.networking.primaryIPAddress} paste.${domain}
+      ${config.networking.primaryIPAddress} man.${domain}
+      ${config.networking.primaryIPAddress} todo.${domain}
+      ${config.networking.primaryIPAddress} logs.${domain}
     '';
 
+    services.openssh.enable = true;
+    services.postfix.enable = true;
+
     services.sourcehut = {
       enable = true;
       services = [
         "builds"
         "git"
+        "hg"
         "meta"
+        "paste"
+        "man"
+        "todo"
       ];
       nginx.enable = true;
       nginx.virtualHost = {
@@ -144,16 +177,20 @@ in
         sslCertificateKey = "${tls-cert}/key.pem";
       };
       postgresql.enable = true;
+      postfix.enable = true;
       redis.enable = true;
 
       meta.enable = true;
       builds = {
         enable = true;
-        # FIXME: see why it does not seem to activate fully.
-        #enableWorker = true;
+        enableWorker = true;
         inherit images;
       };
       git.enable = true;
+      hg.enable = true;
+      paste.enable = true;
+      man.enable = true;
+      todo.enable = true;
 
       settings."sr.ht" = {
         global-domain = config.networking.domain;
@@ -163,13 +200,35 @@ in
       settings."builds.sr.ht" = {
         oauth-client-secret = pkgs.writeText "buildsrht-oauth-client-secret" "2260e9c4d9b8dcedcef642860e0504bc";
         oauth-client-id = "299db9f9c2013170";
+        shell = "/usr/bin/runner-shell";
       };
       settings."git.sr.ht" = {
         oauth-client-secret = pkgs.writeText "gitsrht-oauth-client-secret" "3597288dc2c716e567db5384f493b09d";
         oauth-client-id = "d07cb713d920702e";
       };
+      settings."hg.sr.ht" = {
+        oauth-client-secret = pkgs.writeText "hgsrht-oauth-client-secret" "567db5384e023b09d3597288dc2c716e";
+        oauth-client-id = "920702ed1234713d";
+      };
+      settings."paste.sr.ht" = {
+        oauth-client-secret = pkgs.writeText "hgsrht-oauth-client-secret" "567db5384f493b09d3597288dc2c716e";
+        oauth-client-id = "920702ed07cb713d";
+      };
+      settings."man.sr.ht" = {
+        oauth-client-secret = pkgs.writeText "hgsrht-oauth-client-secret" "1234b5384f493b09d3597288dc2c716e";
+        oauth-client-id = "123402ed07cb713d";
+      };
+      settings."todo.sr.ht" = {
+        oauth-client-secret = pkgs.writeText "hgsrht-oauth-client-secret" "abcdb5384f493b09d3597288dc2c716e";
+        oauth-client-id = "abcd02ed07cb713d";
+      };
       settings.webhooks.private-key = pkgs.writeText "webhook-key" "Ra3IjxgFiwG9jxgp4WALQIZw/BMYt30xWiOsqD0J7EA=";
       settings.mail = {
+        smtp-host = "localhost";
+        smtp-port = 25;
+        smtp-encryption = "insecure";
+        smtp-auth = "none";
+        smtp-user = "unused"; # for some stupid reason this needs to be set even if auth = "none"
         smtp-from = "root+hut@${domain}";
         # WARNING: take care to keep pgp-privkey outside the Nix store in production,
         # or use LoadCredentialEncrypted=
@@ -225,6 +284,39 @@ in
       enableTCPIP = false;
       settings.unix_socket_permissions = "0770";
     };
+
+    environment.systemPackages = [
+      pkgs.openssh
+      pkgs.git
+      pkgs.mercurial
+      pkgs.hut
+
+      (pkgs.writeScriptBin "register-user"
+      ''#!${pkgs.runtimeShell}
+       set -e
+
+       # register user with username 'user' and password 'password'
+       echo password | metasrht-manageuser -ps -t admin -e test@example.com user
+
+       tokenhash=$(echo -n ${token} | sha512sum | ${pkgs.gawk}/bin/gawk '{print $1}')
+
+       # add a personal access token for this user
+       ${pkgs.postgresql}/bin/psql '${config.services.sourcehut.settings."meta.sr.ht".connection-string}' -c \
+       "insert into oauthtoken (token_hash, token_partial, created, updated, expires, scopes, user_id) values ('$tokenhash', 'nein', '2022-11-19 23:06:00.903505', '2022-11-19 23:06:00.903505', '2050-11-19 23:06:00.903505', '*', 1)"
+
+       # use the same token for the new api
+       ${pkgs.postgresql}/bin/psql '${config.services.sourcehut.settings."meta.sr.ht".connection-string}' -c \
+       "insert into oauth2_grant (token_hash, issued, expires, user_id) values ('$tokenhash', '2022-11-19 23:06:00.903505', '2050-11-19 23:06:00.903505', 1)"
+
+       # setup api client config
+       mkdir -p ~/.config/hut;
+       cat > ~/.config/hut/config <<EOF
+       instance "${domain}" {
+           access-token "${token}"
+       }
+       EOF
+       '')
+    ];
   };
 
   testScript = ''
@@ -239,16 +331,70 @@ in
     machine.succeed("curl -sL http://localhost:5000 | grep meta.${domain}")
     machine.succeed("curl -sL http://meta.${domain} | grep meta.${domain}")
 
-    # Testing buildsrht
-    machine.wait_for_unit("buildsrht.service")
-    machine.wait_for_open_port(5002)
-    machine.succeed("curl -sL http://localhost:5002 | grep builds.${domain}")
-    #machine.wait_for_unit("buildsrht-worker.service")
+    machine.succeed("register-user")
 
     # Testing gitsrht
     machine.wait_for_unit("gitsrht-api.service")
     machine.wait_for_unit("gitsrht.service")
     machine.wait_for_unit("gitsrht-webhooks.service")
     machine.succeed("curl -sL http://git.${domain} | grep git.${domain}")
+    machine.wait_for_unit("sshd")
+    machine.succeed("mkdir -p ~/.ssh && ssh-keygen -f ~/.ssh/id_rsa -N \"\"")
+    machine.succeed("hut meta ssh-key create ~/.ssh/id_rsa.pub")
+    machine.succeed("hut git create test")
+    machine.succeed("git init")
+    machine.succeed("git config core.sshCommand 'ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -F /dev/null'")
+    machine.succeed("echo hello > file && git add file")
+    machine.succeed("git commit -m 'initial import'")
+    machine.succeed("git remote add origin 'gitsrht@git.${domain}:~user/test'")
+    machine.succeed("git push origin master")
+    machine.succeed("git clone 'https://git.${domain}/~user/test'")
+
+    # testing hgsrht
+    machine.wait_for_unit("hgsrht-api.service")
+    machine.wait_for_unit("hgsrht.service")
+    machine.wait_for_unit("hgsrht-webhooks.service")
+    machine.succeed("curl -sL http://hg.${domain} | grep hg.${domain}")
+    machine.succeed("hut hg create blub")
+    machine.succeed("echo '[ui]' > ~/.hgrc")
+    machine.succeed("echo ssh = ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -F /dev/null >> ~/.hgrc")
+    machine.succeed("echo username = test user >> ~/.hgrc")
+    machine.succeed("hg clone 'ssh://hgsrht@hg.${domain}/~user/blub'")
+    machine.succeed("cd blub && echo hello > file && hg add file && hg commit -m blub && hg push")
+    # FIXME
+    # machine.succeed("hg clone 'https://hg.${domain}/~user/blub'")
+
+    # testing pastesrht
+    machine.wait_for_unit("pastesrht-api.service")
+    machine.wait_for_unit("pastesrht.service")
+    machine.succeed("curl -sL http://paste.${domain} | grep paste.${domain}")
+    machine.succeed("echo PasteTestContent > pastefile")
+    machine.succeed("curl -f $(hut paste create pastefile) | grep PasteTestContent")
+
+    # testing mansrht
+    machine.wait_for_unit("mansrht-api.service")
+    machine.wait_for_unit("mansrht.service")
+    machine.succeed("curl -L http://man.${domain} | grep man.${domain}")
+    # no hut(1) support for api
+
+    # testing todosrht
+    machine.wait_for_unit("todosrht-api.service")
+    machine.wait_for_unit("todosrht.service")
+    machine.succeed("curl -L http://todo.${domain} | grep todo.${domain}")
+    machine.succeed("echo description | hut todo create testtracker --stdin")
+    machine.succeed("hut todo -t testtracker list")
+    machine.succeed("sendmail -t < ${ticket}")
+    machine.sleep(5)
+    machine.succeed("hut todo -t testtracker ticket list | grep sucks")
+
+    # Testing buildsrht
+    machine.wait_for_unit("buildsrht.service")
+    machine.wait_for_open_port(5002)
+    machine.succeed("curl -sL http://localhost:5002 | grep builds.${domain}")
+    machine.wait_for_unit("buildsrht-worker.service")
+    machine.succeed("hut builds submit ${manifest}");
+    machine.sleep(30);
+    machine.succeed("hut builds show 1 | grep SUCCESS");
+
   '';
 })
