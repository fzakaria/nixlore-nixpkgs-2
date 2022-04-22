From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] weblate: some wip fixup for moving path into the package
Date: Fri, 22 Apr 2022 14:03:24 +0000
Message-ID: <169797.patch.bace8812b8ff@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/bace8812b8ff1a5c8a0be63c342944a4f66d71ee
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/weblate.nix |  7 ++++---
 pkgs/servers/web-apps/weblate/default.nix   | 16 +++++++++-------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index 268ae1738a4c..c0228704468e 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -88,6 +88,7 @@ let
     gid = "weblate";
     wsgi-file = "${pkgs.weblate}/lib/${pkgs.python3.libPrefix}/site-packages/weblate/wsgi.py";
     pyhome = pkgs.weblate;
+    pythonpath = "${pkgs.weblate}/${pkgs.python3.sitePackages}";
 
     # Some more recommendations by upstream:
     # https://docs.weblate.org/en/latest/admin/install.html#sample-configuration-for-nginx-and-uwsgi
@@ -102,7 +103,7 @@ let
     disable-write-exception = true;
   };
   environment = {
-    PYTHONPATH = "${settings_py}";
+    PYTHONPATH = "${settings_py}:${pkgs.python3.pkgs.makePythonPath pkgs.weblate.propagatedBuildInputs}";
     DJANGO_SETTINGS_MODULE = "settings";
     GI_TYPELIB_PATH = "${pkgs.pango.out}/lib/girepository-1.0:${pkgs.harfbuzz}/lib/girepository-1.0";
   };
@@ -258,7 +259,7 @@ in
           pidFile = "/run/celery/%%n.pid";
           nodes = "celery notify memory backup translate";
           cmd = verb: ''
-            ${pkgs.weblate}/bin/celery multi ${verb} \
+            ${pkgs.weblate.dependencyEnv}/bin/celery multi ${verb} \
               ${nodes} \
               -A "weblate.utils" \
               --pidfile=${pidFile} \
@@ -289,7 +290,7 @@ in
           ExecStart = cmd "start";
           ExecReload = cmd "restart";
           ExecStop = ''
-            ${pkgs.weblate}/bin/celery multi stopwait \
+            ${pkgs.weblate.dependencyEnv}/bin/celery multi stopwait \
               ${nodes} \
               --pidfile=${pidFile}
           '';
diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
index 4657daa5f47b..b66b1aca6c3b 100644
--- a/pkgs/servers/web-apps/weblate/default.nix
+++ b/pkgs/servers/web-apps/weblate/default.nix
@@ -12,7 +12,7 @@
 , mercurial
 }:
 
-(poetry2nix.mkPoetryApplication {
+poetry2nix.mkPoetryApplication {
 
   src = fetchFromGitHub {
     owner = "WeblateOrg";
@@ -34,6 +34,9 @@
 
   overrides = poetry2nix.overrides.withDefaults (
     self: super: {
+      weblate = super.weblate.overridePythonAttrs (old: {
+        propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ [ self.aeidon ];
+      });
       aeidon = super.aeidon.overridePythonAttrs (old: {
         src = fetchFromGitHub {
           owner = "otsaloma";
@@ -72,7 +75,7 @@
     }
   );
 
-  postFixup = let
+  makeWrapperArgs = let
     path = lib.makeBinPath [
       gitSVN
 
@@ -82,10 +85,9 @@
       licensee
       mercurial
     ];
-  in ''
-    wrapProgram $out/bin/weblate \
-      --prefix PATH : "${path}"
-  '';
+  in [
+    "--prefix" "PATH" ":" path
+  ];
 
   meta = with lib; {
     description = "Web based translation tool with tight version control integration";
@@ -94,5 +96,5 @@
     maintainers = with maintainers; [ erictapen ];
   };
 
-}).dependencyEnv
+}
 
