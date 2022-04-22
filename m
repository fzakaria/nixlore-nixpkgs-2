From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] Revert "weblate: use necessary packages in path from the module into the package"
Date: Fri, 22 Apr 2022 14:03:26 +0000
Message-ID: <169797.patch.58e74f16fd94@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/58e74f16fd94e7ce209140aa785c05b920aeadaf
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 706438c5091999a824f835acfd320afe71fbb0d2.
---
 nixos/modules/services/web-apps/weblate.nix | 14 +++++++++-
 pkgs/servers/web-apps/weblate/default.nix   | 31 ++++++++-------------
 2 files changed, 25 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index 268ae1738a4c..5c979cd893f7 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -111,6 +111,15 @@ let
     ((pkgs.lib.concatStrings (pkgs.lib.mapAttrsToList (n: v: "export ${n}=${v}\n") environment)) + ''
       eval -- "\$@"
     '');
+  weblatePath = with pkgs; [
+        gitSVN
+
+        #optional
+        git-review
+        tesseract
+        licensee
+        mercurial
+      ];
 in
 {
 
@@ -229,6 +238,7 @@ in
         "weblate-postgresql-setup.service"
       ];
       inherit environment;
+      path = weblatePath;
       serviceConfig = {
         Type = "oneshot";
         # WorkingDirectory = pkgs.weblate;
@@ -250,6 +260,7 @@ in
       environment = environment // {
         CELERY_WORKER_RUNNING = "1";
       };
+      path = weblatePath;
       # Recommendations from:
       # https://github.com/WeblateOrg/weblate/blob/main/weblate/examples/celery-weblate.service
       serviceConfig =
@@ -313,6 +324,7 @@ in
         "weblate.socket"
       ];
       inherit environment;
+      path = weblatePath;
       serviceConfig = {
         Type = "notify";
         NotifyAccess = "all";
@@ -368,7 +380,7 @@ in
     users.users.weblate = {
       isSystemUser = true;
       group = "weblate";
-      packages = [ weblate-env pkgs.weblate ];
+      packages = [ weblate-env pkgs.weblate ] ++ weblatePath;
     };
 
     users.groups.weblate.members = [ config.services.nginx.user ];
diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
index 4657daa5f47b..259bf4f9c964 100644
--- a/pkgs/servers/web-apps/weblate/default.nix
+++ b/pkgs/servers/web-apps/weblate/default.nix
@@ -4,12 +4,10 @@
 , gettext
 , isocodes
 , xorg
-, makeWrapper
-, gitSVN
-, git-review
-, tesseract
-, licensee
-, mercurial
+, wrapGAppsNoGuiHook
+, gobject-introspection
+, pango
+, harfbuzz
 }:
 
 (poetry2nix.mkPoetryApplication {
@@ -72,20 +70,15 @@
     }
   );
 
-  postFixup = let
-    path = lib.makeBinPath [
-      gitSVN
+  buildInputs = [
+    pango
+    harfbuzz
+  ];
 
-      #optional
-      git-review
-      tesseract
-      licensee
-      mercurial
-    ];
-  in ''
-    wrapProgram $out/bin/weblate \
-      --prefix PATH : "${path}"
-  '';
+  nativeBuildInputs = [
+    wrapGAppsNoGuiHook
+    gobject-introspection
+  ];
 
   meta = with lib; {
     description = "Web based translation tool with tight version control integration";
