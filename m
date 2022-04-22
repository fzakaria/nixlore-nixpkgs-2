From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] Revert "weblate: some wip fixup for moving path into the package"
Date: Fri, 22 Apr 2022 14:03:25 +0000
Message-ID: <169797.patch.9974691fff44@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/9974691fff44cfea44f83990ff7df28f431736a8
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bace8812b8ff1a5c8a0be63c342944a4f66d71ee.
---
 nixos/modules/services/web-apps/weblate.nix |  7 +++----
 pkgs/servers/web-apps/weblate/default.nix   | 16 +++++++---------
 2 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index c0228704468e..268ae1738a4c 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -88,7 +88,6 @@ let
     gid = "weblate";
     wsgi-file = "${pkgs.weblate}/lib/${pkgs.python3.libPrefix}/site-packages/weblate/wsgi.py";
     pyhome = pkgs.weblate;
-    pythonpath = "${pkgs.weblate}/${pkgs.python3.sitePackages}";
 
     # Some more recommendations by upstream:
     # https://docs.weblate.org/en/latest/admin/install.html#sample-configuration-for-nginx-and-uwsgi
@@ -103,7 +102,7 @@ let
     disable-write-exception = true;
   };
   environment = {
-    PYTHONPATH = "${settings_py}:${pkgs.python3.pkgs.makePythonPath pkgs.weblate.propagatedBuildInputs}";
+    PYTHONPATH = "${settings_py}";
     DJANGO_SETTINGS_MODULE = "settings";
     GI_TYPELIB_PATH = "${pkgs.pango.out}/lib/girepository-1.0:${pkgs.harfbuzz}/lib/girepository-1.0";
   };
@@ -259,7 +258,7 @@ in
           pidFile = "/run/celery/%%n.pid";
           nodes = "celery notify memory backup translate";
           cmd = verb: ''
-            ${pkgs.weblate.dependencyEnv}/bin/celery multi ${verb} \
+            ${pkgs.weblate}/bin/celery multi ${verb} \
               ${nodes} \
               -A "weblate.utils" \
               --pidfile=${pidFile} \
@@ -290,7 +289,7 @@ in
           ExecStart = cmd "start";
           ExecReload = cmd "restart";
           ExecStop = ''
-            ${pkgs.weblate.dependencyEnv}/bin/celery multi stopwait \
+            ${pkgs.weblate}/bin/celery multi stopwait \
               ${nodes} \
               --pidfile=${pidFile}
           '';
diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
index b66b1aca6c3b..4657daa5f47b 100644
--- a/pkgs/servers/web-apps/weblate/default.nix
+++ b/pkgs/servers/web-apps/weblate/default.nix
@@ -12,7 +12,7 @@
 , mercurial
 }:
 
-poetry2nix.mkPoetryApplication {
+(poetry2nix.mkPoetryApplication {
 
   src = fetchFromGitHub {
     owner = "WeblateOrg";
@@ -34,9 +34,6 @@ poetry2nix.mkPoetryApplication {
 
   overrides = poetry2nix.overrides.withDefaults (
     self: super: {
-      weblate = super.weblate.overridePythonAttrs (old: {
-        propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ [ self.aeidon ];
-      });
       aeidon = super.aeidon.overridePythonAttrs (old: {
         src = fetchFromGitHub {
           owner = "otsaloma";
@@ -75,7 +72,7 @@ poetry2nix.mkPoetryApplication {
     }
   );
 
-  makeWrapperArgs = let
+  postFixup = let
     path = lib.makeBinPath [
       gitSVN
 
@@ -85,9 +82,10 @@ poetry2nix.mkPoetryApplication {
       licensee
       mercurial
     ];
-  in [
-    "--prefix" "PATH" ":" path
-  ];
+  in ''
+    wrapProgram $out/bin/weblate \
+      --prefix PATH : "${path}"
+  '';
 
   meta = with lib; {
     description = "Web based translation tool with tight version control integration";
@@ -96,5 +94,5 @@ poetry2nix.mkPoetryApplication {
     maintainers = with maintainers; [ erictapen ];
   };
 
-}
+}).dependencyEnv
 
