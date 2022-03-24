From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: move {locate,updatedb} to a separate $locate output
Date: Thu, 24 Mar 2022 04:16:33 +0000
Message-ID: <165492.c1077051033@nixpkgs.nixlore.dev>
In-Reply-To: <165492@nixpkgs.nixlore.dev>
References: <165492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165492#issuecomment-1077051033
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch of the current contents
```diff
From b07b405a9afeb38a158d5639c354eeaec98b4484 Mon Sep 17 00:00:00 2001
From: Artturin <Artturin@artturin.com>
Date: Wed, 23 Mar 2022 21:30:29 +0200
Subject: [PATCH] {findutils,nixos/locate}: remove support for locate from
 findutils

it is not secure and most distros don't include locate in findutils
so it may be the expectation that we don't include findutils locate
either

mlocate and alternatives offer better functionality and security
---
 .../from_md/release-notes/rl-2205.section.xml |  8 ++++++
 .../manual/release-notes/rl-2205.section.md   |  2 ++
 nixos/modules/misc/locate.nix                 | 26 ++++---------------
 pkgs/tools/misc/findutils/default.nix         | 11 ++++++--
 4 files changed, 24 insertions(+), 23 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index ada3834c3aa74..fa3d89bae0d90 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -727,6 +727,14 @@
           migration guide</link> for more details.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>locate</literal> has been removed from
+          <literal>findutils</literal> and <literal>findutils</literal>
+          <literal>locate</literal> support has been removed from the
+          <literal>locate</literal> module.
+        </para>
+      </listitem>
       <listitem>
         <para>
           For <literal>pkgs.python3.pkgs.ipython</literal>, its direct
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 0262b3dcc3411..b32ea18b1a933 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -294,6 +294,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The `autorestic` package has been upgraded from 1.3.0 to 1.5.0 which introduces breaking changes in config file, check [their migration guide](https://autorestic.vercel.app/migration/1.4_1.5) for more details.
 
+- `locate` has been removed from `findutils` and `findutils` `locate` support has been removed from the `locate` module.
+
 - For `pkgs.python3.pkgs.ipython`, its direct dependency `pkgs.python3.pkgs.matplotlib-inline`
   (which is really an adapter to integrate matplotlib in ipython if it is installed) does
   not depend on `pkgs.python3.pkgs.matplotlib` anymore.
diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
index 204a891430082..c15790b88fdf1 100644
--- a/nixos/modules/misc/locate.nix
+++ b/nixos/modules/misc/locate.nix
@@ -7,12 +7,12 @@ let
   isMLocate = hasPrefix "mlocate" cfg.locate.name;
   isPLocate = hasPrefix "plocate" cfg.locate.name;
   isMorPLocate = (isMLocate || isPLocate);
-  isFindutils = hasPrefix "findutils" cfg.locate.name;
 in
 {
   imports = [
     (mkRenamedOptionModule [ "services" "locate" "period" ] [ "services" "locate" "interval" ])
     (mkRemovedOptionModule [ "services" "locate" "includeStore" ] "Use services.locate.prunePaths")
+    (mkRemovedOptionModule [ "services" "locate" "localuser" ] "Support for findutils locate has been removed from the locate module, remove this option from your configuration")
   ];
 
   options.services.locate = with types; {
@@ -27,9 +27,9 @@ in
 
     locate = mkOption {
       type = package;
-      default = pkgs.findutils;
-      defaultText = literalExpression "pkgs.findutils";
-      example = literalExpression "pkgs.mlocate";
+      default = pkgs.mlocate;
+      defaultText = literalExpression "pkgs.mlocate";
+      example = literalExpression "pkgs.plocate";
       description = ''
         The locate implementation to use
       '';
@@ -68,15 +68,6 @@ in
       '';
     };
 
-    localuser = mkOption {
-      type = nullOr str;
-      default = "nobody";
-      description = ''
-        The user to search non-network directories as, using
-        <command>su</command>.
-      '';
-    };
-
     pruneFS = mkOption {
       type = listOf str;
       default = [
@@ -183,7 +174,7 @@ in
 
     pruneNames = mkOption {
       type = listOf str;
-      default = lib.optionals (!isFindutils) [ ".bzr" ".cache" ".git" ".hg" ".svn" ];
+      default = [ ".bzr" ".cache" ".git" ".hg" ".svn" ];
       defaultText = literalDocBook ''
         <literal>[ ".bzr" ".cache" ".git" ".hg" ".svn" ]</literal>, if
         supported by the locate implementation (i.e. mlocate or plocate).
@@ -249,12 +240,6 @@ in
       };
     };
 
-    warnings = optional (isMorPLocate && cfg.localuser != null)
-      "mlocate does not support the services.locate.localuser option; updatedb will run as root. (Silence with services.locate.localuser = null.)"
-    ++ optional (isFindutils && cfg.pruneNames != [ ])
-      "findutils locate does not support pruning by directory component"
-    ++ optional (isFindutils && cfg.pruneBindMounts)
-      "findutils locate does not support skipping bind mounts";
 
     systemd.services.update-locatedb = {
       description = "Update Locate Database";
@@ -278,7 +263,6 @@ in
           ''
         else ''
           exec ${cfg.locate}/bin/updatedb \
-            ${optionalString (cfg.localuser != null && !isMorPLocate) "--localuser=${cfg.localuser}"} \
             --output=${toString cfg.output} ${concatStringsSep " " cfg.extraFlags}
         '';
       environment = optionalAttrs (!isMorPLocate) {
diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index 56d710c854549..f4267551e6c5e 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -18,11 +18,18 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace xargs/xargs.c --replace 'char default_cmd[] = "echo";' 'char default_cmd[] = "${coreutils}/bin/echo";'
+
+    # taken from arch https://github.com/archlinux/svntogit-packages/blob/packages/findutils/trunk/PKGBUILD
+    # don't build locate and updatedb
+    sed -e '/^SUBDIRS/s/locate//' -e 's/frcode locate updatedb//' -i Makefile.in
   '';
 
-  patches = [ ./no-install-statedir.patch ];
+  preBuild = ''
+    # we don't build locate, but the docs want a file there.
+    make -C locate dblocation.texi
+  '';
 
-  buildInputs = [ coreutils ]; # bin/updatedb script needs to call sort
+  patches = [ ./no-install-statedir.patch ];
 
   # Since glibc-2.25 the i686 tests hang reliably right after test-sleep.
   doCheck
```
