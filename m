From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] nixos/sourcehut: PR suggestions
Date: Tue, 16 Feb 2021 00:38:34 +0000
Message-ID: <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/ecec39ed0835258ce8da43356986c2affd9cdcd9
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/misc/sourcehut/builds.nix        |  3 ++-
 .../services/misc/sourcehut/default.nix       |  8 ++++----
 .../services/misc/sourcehut/dispatch.nix      |  3 ++-
 nixos/modules/services/misc/sourcehut/git.nix |  5 +++--
 nixos/modules/services/misc/sourcehut/hg.nix  | 20 +++++++++----------
 nixos/modules/services/misc/sourcehut/hub.nix |  3 ++-
 .../modules/services/misc/sourcehut/lists.nix |  3 ++-
 nixos/modules/services/misc/sourcehut/man.nix |  3 ++-
 .../modules/services/misc/sourcehut/meta.nix  |  5 +++--
 .../modules/services/misc/sourcehut/paste.nix |  3 ++-
 .../services/misc/sourcehut/sourcehut.xml     |  1 -
 .../modules/services/misc/sourcehut/todo.nix  |  3 ++-
 12 files changed, 34 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
index bacee3f9b887..372ee4d7a5d4 100644
--- a/nixos/modules/services/misc/sourcehut/builds.nix
+++ b/nixos/modules/services/misc/sourcehut/builds.nix
@@ -23,7 +23,7 @@ in
       type = types.port;
       default = 5002;
       description = ''
-        Port to run the "builds" module on.
+        Port on which the "builds" module should listen.
       '';
     };
 
@@ -107,6 +107,7 @@ in
     users = {
       users = {
         "${user}" = {
+          isSystemUser = true;
           group = user;
           extraGroups = lib.optionals cfg.builds.enableWorker [ "docker" ];
           description = "builds.sr.ht user";
diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index 6c1d8679508f..1b479bff545f 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -54,7 +54,7 @@ in
       default = false;
       description = ''
         Enable sourcehut - git hosting, continuous integration, mailing list, ticket tracking,
-        task dispatching, wiki and account management services.
+        task dispatching, wiki and account management services
       '';
     };
 
@@ -119,14 +119,14 @@ in
     assertions =
       [
         {
-          assertion = with cfgIni."sr.ht"; secret-key != null && stringLength secret-key == 32;
-          message = "sr.ht's secret key must be defined and of a 32 byte length.";
+          assertion = with cfgIni."sr.ht"; private-key != null && stringLength private-key == 44;
+          message = "sr.ht's private key must be defined and of a 44 byte length.";
         }
 
         # Is it always 44 characters...? At least from the times I've generated one...
         {
           assertion = with cfgIni.webhooks; private-key != null && stringLength private-key == 44;
-          message = "The webhook's private key must be defined and of a 44 byte length."
+          message = "The webhook's private key must be defined and of a 44 byte length.";
         }
 
         {
diff --git a/nixos/modules/services/misc/sourcehut/dispatch.nix b/nixos/modules/services/misc/sourcehut/dispatch.nix
index f2edeafbd4e7..a9db17bebe8e 100644
--- a/nixos/modules/services/misc/sourcehut/dispatch.nix
+++ b/nixos/modules/services/misc/sourcehut/dispatch.nix
@@ -23,7 +23,7 @@ in
       type = types.port;
       default = 5005;
       description = ''
-        Port to run the "dispatch" module on.
+        Port on which the "dispatch" module should listen.
       '';
     };
 
@@ -49,6 +49,7 @@ in
     users = {
       users = {
         "${user}" = {
+          isSystemUser = true;
           group = user;
           description = "dispatch.sr.ht user";
         };
diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
index 3c36d9d48650..d5a03f464dc7 100644
--- a/nixos/modules/services/misc/sourcehut/git.nix
+++ b/nixos/modules/services/misc/sourcehut/git.nix
@@ -26,7 +26,7 @@ in
       type = types.port;
       default = 5001;
       description = ''
-        Port to run the "git" module on.
+        Port on which the "git" module should listen.
       '';
     };
 
@@ -72,6 +72,7 @@ in
     users = {
       users = {
         "${user}" = {
+          isSystemUser = true;
           group = user;
           # https://stackoverflow.com/questions/22314298/git-push-results-in-fatal-protocol-error-bad-line-length-character-this
           # Probably could use gitsrht-shell if output is restricted to just parameters...
@@ -162,7 +163,7 @@ in
       "git.sr.ht".webhooks = mkDefault "redis://${rcfg.bind}:${toString rcfg.port}/1";
 
       # A post-update script which is installed in every git repo.
-      "git.sr.ht".post-update-script = mkDefault "${pkgs.sourcehut.gitsrht.updateHook}/bin/gitsrht-update-hook";
+      "git.sr.ht".post-update-script = mkDefault "${pkgs.sourcehut.gitsrht}/bin/gitsrht-update-hook";
 
       # git.sr.ht's OAuth client ID and secret for meta.sr.ht
       # Register your client at meta.example.org/oauth
diff --git a/nixos/modules/services/misc/sourcehut/hg.nix b/nixos/modules/services/misc/sourcehut/hg.nix
index cdceda49bb97..5cd36bb04550 100644
--- a/nixos/modules/services/misc/sourcehut/hg.nix
+++ b/nixos/modules/services/misc/sourcehut/hg.nix
@@ -25,7 +25,7 @@ in
       type = types.port;
       default = 5010;
       description = ''
-        Port to run the "hg" module on.
+        Port on which the "hg" module should listen.
       '';
     };
 
@@ -67,19 +67,19 @@ in
     environment.systemPackages = [ pkgs.mercurial ];
 
     users = {
-      users = [
-        {
-          name = user;
+      users = {
+        "${user}" = {
+          isSystemUser = true;
           group = user;
           # Assuming hg.sr.ht needs this too
           shell = pkgs.bash;
           description = "hg.sr.ht user";
-        }
-      ];
+        };
+      };
 
-      groups = [
-        { name = user; }
-      ];
+      groups = {
+        "${user}" = { };
+      };
     };
 
     services = {
@@ -88,7 +88,7 @@ in
 
       openssh.authorizedKeysCommand = ''/etc/ssh/hgsrht-dispatch "%u" "%h" "%t" "%k"'';
       openssh.authorizedKeysCommandUser = "root";
-      openssh.extraConfig = '
+      openssh.extraConfig = ''
         PermitUserEnvironment SRHT_*
       '';
 
diff --git a/nixos/modules/services/misc/sourcehut/hub.nix b/nixos/modules/services/misc/sourcehut/hub.nix
index e7ab281ffb5c..68ff6173ba50 100644
--- a/nixos/modules/services/misc/sourcehut/hub.nix
+++ b/nixos/modules/services/misc/sourcehut/hub.nix
@@ -23,7 +23,7 @@ in
       type = types.port;
       default = 5014;
       description = ''
-        Port to run the "hub" module on.
+        Port on which the "hub" module should listen.
       '';
     };
 
@@ -48,6 +48,7 @@ in
     users = {
       users = {
         "${user}" = {
+          isSystemUser = true;
           group = user;
           description = "hub.sr.ht user";
         };
diff --git a/nixos/modules/services/misc/sourcehut/lists.nix b/nixos/modules/services/misc/sourcehut/lists.nix
index 87817d33be72..9ca8335d648e 100644
--- a/nixos/modules/services/misc/sourcehut/lists.nix
+++ b/nixos/modules/services/misc/sourcehut/lists.nix
@@ -27,7 +27,7 @@ in
       type = types.port;
       default = 5006;
       description = ''
-        Port to run the "lists" module on.
+        Port on which the "lists" module should listen.
       '';
     };
 
@@ -52,6 +52,7 @@ in
     users = {
       users = {
         "${user}" = {
+          isSystemUser = true;
           group = user;
           extraGroups = [ "postfix" ];
           description = "lists.sr.ht user";
diff --git a/nixos/modules/services/misc/sourcehut/man.nix b/nixos/modules/services/misc/sourcehut/man.nix
index 980733e9e0a8..7693396d187c 100644
--- a/nixos/modules/services/misc/sourcehut/man.nix
+++ b/nixos/modules/services/misc/sourcehut/man.nix
@@ -23,7 +23,7 @@ in
       type = types.port;
       default = 5004;
       description = ''
-        Port to run the "man" module on.
+        Port on which the "man" module should listen.
       '';
     };
 
@@ -56,6 +56,7 @@ in
     users = {
       users = {
         "${user}" = {
+          isSystemUser = true;
           group = user;
           description = "man.sr.ht user";
         };
diff --git a/nixos/modules/services/misc/sourcehut/meta.nix b/nixos/modules/services/misc/sourcehut/meta.nix
index ee7125822b70..3fdf3240614e 100644
--- a/nixos/modules/services/misc/sourcehut/meta.nix
+++ b/nixos/modules/services/misc/sourcehut/meta.nix
@@ -24,7 +24,7 @@ in
       type = types.port;
       default = 5000;
       description = ''
-        Port to run the "meta" module on.
+        Port on which the "meta" module should listen.
       '';
     };
 
@@ -56,7 +56,8 @@ in
 
     users = {
       users = {
-        "${user}" = {
+        ${user} = {
+          isSystemUser = true;
           group = user;
           description = "meta.sr.ht user";
         };
diff --git a/nixos/modules/services/misc/sourcehut/paste.nix b/nixos/modules/services/misc/sourcehut/paste.nix
index a4c0b5b5ef2b..3a9a5304e43c 100644
--- a/nixos/modules/services/misc/sourcehut/paste.nix
+++ b/nixos/modules/services/misc/sourcehut/paste.nix
@@ -24,7 +24,7 @@ in
       type = types.port;
       default = 5011;
       description = ''
-        Port to run the "paste" module on.
+        Port on which the "paste" module should listen.
       '';
     };
 
@@ -49,6 +49,7 @@ in
     users = {
       users = {
         "${user}" = {
+          isSystemUser = true;
           group = user;
           description = "paste.sr.ht user";
         };
diff --git a/nixos/modules/services/misc/sourcehut/sourcehut.xml b/nixos/modules/services/misc/sourcehut/sourcehut.xml
index 70c370e8e4fd..bfe89e9e2f69 100644
--- a/nixos/modules/services/misc/sourcehut/sourcehut.xml
+++ b/nixos/modules/services/misc/sourcehut/sourcehut.xml
@@ -49,7 +49,6 @@ in {
         global-domain = "${fqdn}";
         origin = "https://${fqdn}";
         # Produce keys with srht-keygen.
-        secret-key= "SECRET";
         network-key = "SECRET";
         service-key = "SECRET";
         private-key= "SECRET";
diff --git a/nixos/modules/services/misc/sourcehut/todo.nix b/nixos/modules/services/misc/sourcehut/todo.nix
index e3e957b49ab7..c6c337233728 100644
--- a/nixos/modules/services/misc/sourcehut/todo.nix
+++ b/nixos/modules/services/misc/sourcehut/todo.nix
@@ -24,7 +24,7 @@ in
       type = types.port;
       default = 5003;
       description = ''
-        Port to run the "todo" module on.
+        Port on which the "todo" module should listen.
       '';
     };
 
@@ -49,6 +49,7 @@ in
     users = {
       users = {
         "${user}" = {
+          isSystemUser = true;
           group = user;
           extraGroups = [ "postfix" ];
           description = "todo.sr.ht user";
