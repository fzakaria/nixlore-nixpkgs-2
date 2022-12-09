From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] generic-updater: enable passing path to .nix file
Date: Fri, 09 Dec 2022 09:08:04 +0000
Message-ID: <205264.patch.6b72cfdba647@nixpkgs.nixlore.dev>
In-Reply-To: <205264@nixpkgs.nixlore.dev>
References: <205264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205264/commits/6b72cfdba647886799f27066163c3e3737ad081f
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows packages that are split into multiple files (for example,
generic.nix and 3.nix) to use the generic update script (and therefore
be updated by r-ryantm).
---
 pkgs/common-updater/generic-updater.nix       | 32 ++++++++++++-------
 pkgs/common-updater/git-updater.nix           |  4 ++-
 .../development/libraries/mbedtls/generic.nix |  7 ++++
 3 files changed, 30 insertions(+), 13 deletions(-)

diff --git a/pkgs/common-updater/generic-updater.nix b/pkgs/common-updater/generic-updater.nix
index e75a6dd7ab05..1c0edaec3019 100644
--- a/pkgs/common-updater/generic-updater.nix
+++ b/pkgs/common-updater/generic-updater.nix
@@ -1,4 +1,4 @@
-{ stdenv, writeScript, coreutils, gnugrep, gnused, common-updater-scripts, nix }:
+{ lib, stdenv, writeScript, coreutils, gnugrep, gnused, common-updater-scripts, nix }:
 
 { name ? null
 , pname ? null
@@ -9,27 +9,31 @@
 , rev-prefix ? ""
 , odd-unstable ? false
 , patchlevel-unstable ? false
+# Path to the .nix file to update - this file must contain the version and hash
+, file ? null
 }:
 
 let
   # where to print git commands and debugging messages
   fileForGitCommands = "update-git-commits.txt";
 
+  scriptVars = lib.toShellVars {
+    inherit name pname version file;
+    attr_path = attrPath;
+    version_lister = versionLister;
+    ignored_versions = ignoredVersions;
+    rev_prefix = rev-prefix;
+    odd_unstable = odd-unstable;
+    patchlevel_unstable = patchlevel-unstable;
+  };
+
   # shell script to update package
   updateScript = writeScript "generic-update-script.sh" ''
     #! ${stdenv.shell}
     set -o errexit
     set -x
 
-    name="$1"
-    pname="$2"
-    version="$3"
-    attr_path="$4"
-    version_lister="$5"
-    ignored_versions="$6"
-    rev_prefix="$7"
-    odd_unstable="$8"
-    patchlevel_unstable="$9"
+    ${scriptVars}
 
     [[ -n "$name" ]] || name="$UPDATE_NIX_NAME"
     [[ -n "$pname" ]] || pname="$UPDATE_NIX_PNAME"
@@ -105,7 +109,11 @@ let
       fi
 
       # update the nix expression
-      ${common-updater-scripts}/bin/update-source-version "$attr_path" "$latest_tag"
+      update_source_args=("$attr_path" "$latest_tag")
+      if [ -n "$file" ]; then
+        update_source_args+=("--file=$file")
+      fi
+      ${common-updater-scripts}/bin/update-source-version "''${update_source_args[@]}"
     fi
 
     echo "" >> ${fileForGitCommands}
@@ -113,5 +121,5 @@ let
 
 in {
   name = "generic-update-script";
-  command = [ updateScript name pname version attrPath versionLister ignoredVersions rev-prefix odd-unstable patchlevel-unstable ];
+  command = [ updateScript ];
 }
diff --git a/pkgs/common-updater/git-updater.nix b/pkgs/common-updater/git-updater.nix
index 86bf88ada8c4..fd489b6a2969 100644
--- a/pkgs/common-updater/git-updater.nix
+++ b/pkgs/common-updater/git-updater.nix
@@ -13,9 +13,11 @@
 # an explicit url is needed when src.meta.homepage or src.url don't
 # point to a git repo (eg. when using fetchurl, fetchzip, ...)
 , url ? null
+# Path to the .nix file to update - this file must contain the version and hash
+, file ? null
 }:
 
 genericUpdater {
-  inherit pname version attrPath ignoredVersions rev-prefix odd-unstable patchlevel-unstable;
+  inherit pname version attrPath ignoredVersions rev-prefix odd-unstable patchlevel-unstable file;
   versionLister = "${common-updater-scripts}/bin/list-git-tags ${lib.optionalString (url != null) "--url=${url}"}";
 }
diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
index bb87c6dbc8ad..44413c2c659e 100644
--- a/pkgs/development/libraries/mbedtls/generic.nix
+++ b/pkgs/development/libraries/mbedtls/generic.nix
@@ -8,6 +8,7 @@
 , ninja
 , perl # Project uses Perl for scripting and testing
 , python3
+, gitUpdater
 
 , enableThreading ? true # Threading can be disabled to increase security https://tls.mbed.org/kb/development/thread-safety-and-multi-threading
 }:
@@ -38,6 +39,12 @@ stdenv.mkDerivation rec {
     "-Wno-error=format-truncation"
   ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "${pname}-";
+    ignoredVersions = "^[^${lib.versions.major version}]";
+    file = "pkgs/development/libraries/mbedtls/${lib.versions.major version}.nix";
+  };
+
   meta = with lib; {
     homepage = "https://www.trustedfirmware.org/projects/mbed-tls/";
     changelog = "https://github.com/Mbed-TLS/mbedtls/blob/${pname}-${version}/ChangeLog";
