From: "Forkk" <contact@forkk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] multimc -> multimc-bin
Date: Sat, 19 Feb 2022 21:56:14 +0000
Message-ID: <160960.patch.c01bca038ae0@nixpkgs.nixlore.dev>
In-Reply-To: <160960@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960/commits/c01bca038ae0b433118b7f3bede8a55ff5b41f8a
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml  | 18 +++++++++---------
 .../manual/release-notes/rl-2205.section.md    | 10 +++++-----
 pkgs/games/multimc/default.nix                 |  4 ++--
 pkgs/top-level/all-packages.nix                |  2 +-
 4 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 866027f7ea23..a935ff62a005 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -505,6 +505,15 @@
           loaded.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>multimc</literal> has been replaced with
+          <literal>multimc-bin</literal>, which is a self-updating
+          package that uses official binaries from upstream. Users with
+          existing installations need not take any steps, as the new
+          package stores data in the same locations as the previous one.
+        </para>
+      </listitem>
       <listitem>
         <para>
           The iputils package, which is installed by default, no longer
@@ -861,15 +870,6 @@
           files.
         </para>
       </listitem>
-      <listitem>
-        <para>
-          <literal>multimc</literal> has been replaced with a
-          self-updating package which uses official binaries from
-          upstream. Users with existing installations need not take any
-          steps, as the new package stores data in the same locations as
-          the previous one.
-        </para>
-      </listitem>
       <listitem>
         <para>
           A new option
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index c8ef7c9170b3..a15ec558065d 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -164,6 +164,11 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `idris2` now requires `--package` when using packages `contrib` and `network`, while previously these idris2 packages were automatically loaded.
 
+- `multimc` has been replaced with `multimc-bin`, which is a self-updating
+  package that uses official binaries from upstream. Users with existing
+  installations need not take any steps, as the new package stores data in the
+  same locations as the previous one.
+
 - The iputils package, which is installed by default, no longer provides the
   legacy tools `tftpd` and `traceroute6`. More tools (`ninfod`, `rarpd`, and
   `rdisc`) are going to be removed in the next release. See
@@ -293,11 +298,6 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The option `services.duplicati.dataDir` has been added to allow changing the location of duplicati's files.
 
-- `multimc` has been replaced with a self-updating package which uses official
-  binaries from upstream. Users with existing installations need not take any
-  steps, as the new package stores data in the same locations as the previous
-  one.
-
 - A new option `boot.initrd.extraModprobeConfig` has been added which can be used to configure kernel modules that are loaded in the initrd.
 
 - `nixos-generate-config` now puts the dhcp configuration in `hardware-configuration.nix` instead of `configuration.nix`.
diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index c938a09e3f15..730c00046aab 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -14,7 +14,7 @@
 }:
 let
 multimc = stdenv.mkDerivation rec {
-  name = "multimc";
+  name = "multimc-bin";
 
   src = ./.;
 
@@ -72,7 +72,7 @@ jvmSymlinks = stdenv.mkDerivation rec {
 };
 in
 buildFHSUserEnv {
-  name = "multimc";
+  name = "multimc-bin";
   targetPkgs = pkgs: with pkgs; with xorg; [
     # MultiMC and direct dependencies.
     multimc qt5.full zlib
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36de60af55e9..269274d3a267 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31052,7 +31052,7 @@ with pkgs;
 
   mrrescue = callPackage ../games/mrrescue { };
 
-  multimc = callPackage ../games/multimc { };
+  multimc-bin = callPackage ../games/multimc { };
 
   mudlet = libsForQt5.callPackage ../games/mudlet {
     lua = lua5_1;
