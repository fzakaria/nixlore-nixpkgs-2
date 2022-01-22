From: "Eirik Nygaard" <eirik@ngrd.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/locate Add support for plocate
Date: Sat, 22 Jan 2022 18:01:09 +0000
Message-ID: <156185.patch.3c02d58b202a@nixpkgs.nixlore.dev>
In-Reply-To: <156185@nixpkgs.nixlore.dev>
References: <156185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156185/commits/3c02d58b202acfe7619257657409e7eb0bdf19d7
X-GitHub-Login: ean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/locate.nix        | 43 +++++++++++++++++++++-------
 pkgs/tools/misc/plocate/dbfile.patch | 29 +++++++++++++++++++
 pkgs/tools/misc/plocate/default.nix  | 13 ++++++---
 3 files changed, 70 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/tools/misc/plocate/dbfile.patch

diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
index 5fd82aa963bf..239628215ded 100644
--- a/nixos/modules/misc/locate.nix
+++ b/nixos/modules/misc/locate.nix
@@ -5,6 +5,8 @@ with lib;
 let
   cfg = config.services.locate;
   isMLocate = hasPrefix "mlocate" cfg.locate.name;
+  isPLocate = hasPrefix "plocate" cfg.locate.name;
+  isMorPLocate = (isMLocate || isPLocate);
   isFindutils = hasPrefix "findutils" cfg.locate.name;
 in {
   imports = [
@@ -188,24 +190,41 @@ in {
   };
 
   config = mkIf cfg.enable {
-    users.groups = mkIf isMLocate { mlocate = {}; };
+    users.groups = mkMerge [
+      (mkIf isMLocate { mlocate = {}; })
+      (mkIf isPLocate { plocate = {}; })
+    ];
 
-    security.wrappers = mkIf isMLocate {
-      locate = {
-        group = "mlocate";
+    security.wrappers = let
+      common = {
         owner = "root";
         permissions = "u+rx,g+x,o+x";
         setgid = true;
         setuid = false;
-        source = "${cfg.locate}/bin/locate";
       };
+      mlocate = (mkIf isMLocate {
+        group = "mlocate";
+        source = "${cfg.locate}/bin/locate";
+      });
+      plocate = (mkIf isPLocate {
+        group = "plocate";
+        source = "${cfg.locate}/bin/plocate";
+      });
+    in mkIf isMorPLocate {
+      locate = mkMerge [
+        common
+        mlocate
+        plocate
+      ];
+      plocate = (mkIf isPLocate (mkMerge [ common plocate ]));
     };
 
+
     nixpkgs.config = { locate.dbfile = cfg.output; };
 
     environment.systemPackages = [ cfg.locate ];
 
-    environment.variables = mkIf (!isMLocate)
+    environment.variables = mkIf (!isMorPLocate)
       { LOCATE_PATH = cfg.output;
       };
 
@@ -221,18 +240,18 @@ in {
       };
     };
 
-    warnings = optional (isMLocate && cfg.localuser != null) "mlocate does not support the services.locate.localuser option; updatedb will run as root. (Silence with services.locate.localuser = null.)"
+    warnings = optional (isMorPLocate && cfg.localuser != null) "mlocate does not support the services.locate.localuser option; updatedb will run as root. (Silence with services.locate.localuser = null.)"
             ++ optional (isFindutils && cfg.pruneNames != []) "findutils locate does not support pruning by directory component"
             ++ optional (isFindutils && cfg.pruneBindMounts) "findutils locate does not support skipping bind mounts";
 
     systemd.services.update-locatedb =
       { description = "Update Locate Database";
-        path = mkIf (!isMLocate) [ pkgs.su ];
+        path = mkIf (!isMorPLocate) [ pkgs.su ];
 
         # mlocate's updatedb takes flags via a configuration file or
         # on the command line, but not by environment variable.
         script =
-          if isMLocate
+          if isMorPLocate
           then let toFlags = x: optional (cfg.${x} != [])
                                          "--${lib.toLower x} '${concatStringsSep " " cfg.${x}}'";
                    args = concatLists (map toFlags ["pruneFS" "pruneNames" "prunePaths"]);
@@ -244,10 +263,10 @@ in {
           ''
           else ''
             exec ${cfg.locate}/bin/updatedb \
-              ${optionalString (cfg.localuser != null && ! isMLocate) "--localuser=${cfg.localuser}"} \
+              ${optionalString (cfg.localuser != null && ! isMorPLocate) "--localuser=${cfg.localuser}"} \
               --output=${toString cfg.output} ${concatStringsSep " " cfg.extraFlags}
           '';
-        environment = optionalAttrs (!isMLocate) {
+        environment = optionalAttrs (!isMorPLocate) {
           PRUNEFS = concatStringsSep " " cfg.pruneFS;
           PRUNEPATHS = concatStringsSep " " cfg.prunePaths;
           PRUNENAMES = concatStringsSep " " cfg.pruneNames;
@@ -274,4 +293,6 @@ in {
         timerConfig.OnCalendar = cfg.interval;
       };
   };
+
+  meta.maintainers = with lib.maintainers; [ SuperSandro2000 ];
 }
diff --git a/pkgs/tools/misc/plocate/dbfile.patch b/pkgs/tools/misc/plocate/dbfile.patch
new file mode 100644
index 000000000000..4e0278ae286d
--- /dev/null
+++ b/pkgs/tools/misc/plocate/dbfile.patch
@@ -0,0 +1,29 @@
+commit 26e7bf8bcb2823819c87115e07932c0d2ba88170 (HEAD -> configurable-dbfile-path)
+Author: Eirik Nygaard <eirik@ngrd.no>
+Date:   Sun Jan 23 12:05:01 2022 +0100
+
+    Make entire path for plocate database configurable
+
+diff --git a/meson.build b/meson.build
+index 435cd0a..8dc2393 100644
+--- a/meson.build
++++ b/meson.build
+@@ -2,8 +2,7 @@ project('plocate', 'cpp', default_options: ['buildtype=debugoptimized','cpp_std=
+
+ add_project_arguments('-DGROUPNAME="' + get_option('locategroup') + '"', language: 'cpp')
+ add_project_arguments('-DUPDATEDB_CONF="/etc/updatedb.conf"', language: 'cpp')
+-dbdir = join_paths(get_option('sharedstatedir'), 'plocate')
+-dbfile = join_paths(dbdir, 'plocate.db')
++dbfile = join_paths(get_option('sharedstatedir'), get_option('dbpath'))
+ add_project_arguments('-DDBFILE="' + dbfile + '"', language: 'cpp')
+ add_project_arguments('-DPACKAGE_NAME="plocate"', language: 'cpp')
+ add_project_arguments('-DPACKAGE_VERSION="' + meson.project_version() + '"', language: 'cpp')
+diff --git a/meson_options.txt b/meson_options.txt
+index 8ac13c5..a9f3358 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -3,3 +3,4 @@ option('install_systemd', type: 'boolean', value: true, description: 'Install sy
+ option('systemunitdir', type: 'string', description: 'Where to install systemd units to (default: autodetect)')
+ option('locategroup', type: 'string', value: 'plocate', description: 'Group that the install script will use for the .db file')
+ option('updatedb_progname', type: 'string', value: 'updatedb', description: 'Binary name of updatedb')
++option('dbpath', type: 'string', value: 'plocate/plocate.db', description: 'Path to plocate database relative to "sharedstatedir"')
diff --git a/pkgs/tools/misc/plocate/default.nix b/pkgs/tools/misc/plocate/default.nix
index c030c71849f5..53984e26dfc4 100644
--- a/pkgs/tools/misc/plocate/default.nix
+++ b/pkgs/tools/misc/plocate/default.nix
@@ -1,4 +1,5 @@
-{ stdenv
+{ config
+, stdenv
 , lib
 , fetchgit
 , pkg-config
@@ -8,8 +9,9 @@
 , liburing
 , zstd
 }:
-
-stdenv.mkDerivation rec {
+let
+  dbfile = lib.attrByPath [ "locate" "dbfile" ] "/var/cache/locatedb" config;
+in stdenv.mkDerivation rec {
   pname = "plocate";
   version = "1.1.14";
 
@@ -19,6 +21,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-SgvCy03H5aKolbkI1dg/0G5VwT3TdSGenn2h9H4gfTY=";
   };
 
+  patches = [ ./dbfile.patch ];
+
   postPatch = ''
     sed -i meson.build \
       -e '/mkdir\.sh/d'
@@ -30,7 +34,8 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Dsystemunitdir=${placeholder "out"}/etc/systemd/system"
-    "-Dsharedstatedir=/var/lib"
+    "-Dsharedstatedir=${builtins.dirOf dbfile}"
+    "-Ddbpath=${builtins.baseNameOf dbfile}"
   ];
 
   meta = with lib; {
