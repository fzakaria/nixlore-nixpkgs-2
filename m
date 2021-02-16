From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] Apply suggestions from code review
Date: Tue, 16 Feb 2021 00:38:33 +0000
Message-ID: <113244.patch.c3f3935dde35@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/c3f3935dde35029aaad177803a2806704e929c0f
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aaron Andersen <aaron@fosslib.net>
Co-authored-by: Thibaut Marty <github@thibautmarty.fr>
Co-authored-by: malte-v <34393802+malte-v@users.noreply.github.com>
---
 .../modules/services/misc/sourcehut/builds.nix |  2 +-
 .../services/misc/sourcehut/default.nix        |  4 ++--
 nixos/modules/services/misc/sourcehut/git.nix  |  8 ++++----
 nixos/modules/services/misc/sourcehut/hg.nix   | 10 +++++-----
 nixos/modules/services/misc/sourcehut/todo.nix | 18 +++++++++++++++++-
 5 files changed, 29 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
index 9945ed3fa764..bacee3f9b887 100644
--- a/nixos/modules/services/misc/sourcehut/builds.nix
+++ b/nixos/modules/services/misc/sourcehut/builds.nix
@@ -108,7 +108,7 @@ in
       users = {
         "${user}" = {
           group = user;
-          extraGroups = if cfg.builds.enableWorker then [ "docker" ] else [ ];
+          extraGroups = lib.optionals cfg.builds.enableWorker [ "docker" ];
           description = "builds.sr.ht user";
         };
       };
diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index 9630537b3e79..6c1d8679508f 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -98,7 +98,7 @@ in
       default = "/var/lib/sourcehut";
       description = ''
         Root state path for the sourcehut network. If left as the default value
-        this directory will automatically be created before the MPD server
+        this directory will automatically be created before the sourcehut server
         starts, otherwise the sysadmin is responsible for ensuring the
         directory exists with appropriate ownership and permissions.
       '';
@@ -126,7 +126,7 @@ in
         # Is it always 44 characters...? At least from the times I've generated one...
         {
           assertion = with cfgIni.webhooks; private-key != null && stringLength private-key == 44;
-          message = "The webhook's private key must be defined.";
+          message = "The webhook's private key must be defined and of a 44 byte length."
         }
 
         {
diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
index 85ec3a18ea4b..3c36d9d48650 100644
--- a/nixos/modules/services/misc/sourcehut/git.nix
+++ b/nixos/modules/services/misc/sourcehut/git.nix
@@ -51,7 +51,7 @@ in
       default = pkgs.git;
       example = literalExample "pkgs.gitFull";
       description = ''
-        Git pacakge for git.sr.ht. This can help silence collisions.
+        Git package for git.sr.ht. This can help silence collisions.
       '';
     };
   };
@@ -75,7 +75,7 @@ in
           group = user;
           # https://stackoverflow.com/questions/22314298/git-push-results-in-fatal-protocol-error-bad-line-length-character-this
           # Probably could use gitsrht-shell if output is restricted to just parameters...
-          shell = "${pkgs.bash}/bin/bash";
+          shell = pkgs.bash;
           description = "git.sr.ht user";
         };
       };
@@ -89,9 +89,9 @@ in
       cron.systemCronJobs = [ "*/20 * * * * ${cfg.python}/bin/gitsrht-periodic" ];
       fcgiwrap.enable = true;
 
+      openssh.authorizedKeysCommand = ''/etc/ssh/gitsrht-dispatch "%u" "%h" "%t" "%k"'';
+      openssh.authorizedKeysCommandUser = "root";
       openssh.extraConfig = ''
-        AuthorizedKeysCommand /etc/ssh/gitsrht-dispatch "%u" "%h" "%t" "%k"
-        AuthorizedKeysCommandUser root
         PermitUserEnvironment SRHT_*
       '';
 
diff --git a/nixos/modules/services/misc/sourcehut/hg.nix b/nixos/modules/services/misc/sourcehut/hg.nix
index 763765fa8bd3..cdceda49bb97 100644
--- a/nixos/modules/services/misc/sourcehut/hg.nix
+++ b/nixos/modules/services/misc/sourcehut/hg.nix
@@ -49,7 +49,7 @@ in
       type = types.bool;
       default = false;
       description = ''
-        generate clonebundles (which require more disk space but dramatically speed up cloning large repositories)
+        Generate clonebundles (which require more disk space but dramatically speed up cloning large repositories).
       '';
     };
   };
@@ -72,7 +72,7 @@ in
           name = user;
           group = user;
           # Assuming hg.sr.ht needs this too
-          shell = "${pkgs.bash}/bin/bash";
+          shell = pkgs.bash;
           description = "hg.sr.ht user";
         }
       ];
@@ -86,9 +86,9 @@ in
       cron.systemCronJobs = [ "*/20 * * * * ${cfg.python}/bin/hgsrht-periodic" ]
         ++ optional cloneBundles "0 * * * * ${cfg.python}/bin/hgsrht-clonebundles";
 
-      openssh.extraConfig = ''
-        AuthorizedKeysCommand /etc/ssh/hgsrht-dispatch "%u" "%h" "%t" "%k"
-        AuthorizedKeysCommandUser root
+      openssh.authorizedKeysCommand = ''/etc/ssh/hgsrht-dispatch "%u" "%h" "%t" "%k"'';
+      openssh.authorizedKeysCommandUser = "root";
+      openssh.extraConfig = '
         PermitUserEnvironment SRHT_*
       '';
 
diff --git a/nixos/modules/services/misc/sourcehut/todo.nix b/nixos/modules/services/misc/sourcehut/todo.nix
index 34ebccefb9f0..e3e957b49ab7 100644
--- a/nixos/modules/services/misc/sourcehut/todo.nix
+++ b/nixos/modules/services/misc/sourcehut/todo.nix
@@ -50,7 +50,8 @@ in
       users = {
         "${user}" = {
           group = user;
-          description = "meta.sr.ht user";
+          extraGroups = [ "postfix" ];
+          description = "todo.sr.ht user";
         };
       };
       groups = {
@@ -87,6 +88,21 @@ in
           script = "${cfg.python}/bin/gunicorn ${drv.pname}.app:app -b ${cfg.address}:${toString port}";
         };
 
+       todosrht-lmtp = {
+         after = [ "postgresql.service" "network.target" ];
+         bindsTo = [ "postgresql.service" ];
+         wantedBy = [ "multi-user.target" ];
+
+         description = "todo.sr.ht process service";
+         serviceConfig = {
+           Type = "simple";
+           User = user;
+           Restart = "always";
+         };
+
+         script = "${cfg.python}/bin/todosrht-lmtp";
+       };
+
         todosrht-webhooks = {
           after = [ "postgresql.service" "network.target" ];
           requires = [ "postgresql.service" ];
