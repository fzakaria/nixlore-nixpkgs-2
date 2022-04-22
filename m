From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] weblate: use necessary packages in path from the module into the package
Date: Fri, 22 Apr 2022 14:03:22 +0000
Message-ID: <169797.patch.706438c50919@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/706438c5091999a824f835acfd320afe71fbb0d2
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/weblate.nix | 14 +-------------
 pkgs/servers/web-apps/weblate/default.nix   | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index 07d93e7f2a54..47c708619756 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -110,15 +110,6 @@ let
     ((pkgs.lib.concatStrings (pkgs.lib.mapAttrsToList (n: v: "export ${n}=${v}\n") environment)) + ''
       eval -- "\$@"
     '');
-  weblatePath = with pkgs; [
-        gitSVN
-
-        #optional
-        git-review
-        tesseract
-        licensee
-        mercurial
-      ];
 in
 {
 
@@ -237,7 +228,6 @@ in
         "weblate-postgresql-setup.service"
       ];
       inherit environment;
-      path = weblatePath;
       serviceConfig = {
         Type = "oneshot";
         # WorkingDirectory = pkgs.weblate;
@@ -259,7 +249,6 @@ in
       environment = environment // {
         CELERY_WORKER_RUNNING = "1";
       };
-      path = weblatePath;
       # Recommendations from:
       # https://github.com/WeblateOrg/weblate/blob/main/weblate/examples/celery-weblate.service
       serviceConfig =
@@ -323,7 +312,6 @@ in
         "weblate.socket"
       ];
       inherit environment;
-      path = weblatePath;
       serviceConfig = {
         Type = "notify";
         NotifyAccess = "all";
@@ -379,7 +367,7 @@ in
     users.users.weblate = {
       isSystemUser = true;
       group = "weblate";
-      packages = [ weblate-env pkgs.weblate ] ++ weblatePath;
+      packages = [ weblate-env pkgs.weblate ];
     };
 
     users.groups.weblate.members = [ config.services.nginx.user ];
diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
index 259bf4f9c964..1f4846ef5e40 100644
--- a/pkgs/servers/web-apps/weblate/default.nix
+++ b/pkgs/servers/web-apps/weblate/default.nix
@@ -8,6 +8,12 @@
 , gobject-introspection
 , pango
 , harfbuzz
+, makeWrapper
+, gitSVN
+, git-review
+, tesseract
+, licensee
+, mercurial
 }:
 
 (poetry2nix.mkPoetryApplication {
@@ -80,6 +86,21 @@
     gobject-introspection
   ];
 
+  postFixup = let
+  path = lib.makeBinPath [
+      gitSVN
+
+      #optional
+      git-review
+      tesseract
+      licensee
+      mercurial
+    ];
+  in ''
+    wrapProgram $out/bin/weblate \
+      --prefix PATH : "${path}"
+  '';
+
   meta = with lib; {
     description = "Web based translation tool with tight version control integration";
     homepage = https://weblate.org/;
