From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Replace squeak with opensmalltalk-vm-squeak
Date: Fri, 26 Nov 2021 10:45:20 +0000
Message-ID: <147478.patch.07033380d5db@nixpkgs.nixlore.dev>
In-Reply-To: <147478@nixpkgs.nixlore.dev>
References: <147478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147478/commits/07033380d5db9a5760204a7f5fc37ee1fccdd6df
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2111.section.xml | 7 +++++++
 nixos/doc/manual/release-notes/rl-2111.section.md          | 2 ++
 pkgs/development/compilers/squeak/default.nix              | 2 +-
 pkgs/top-level/all-packages.nix                            | 3 ++-
 4 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index fb98b6a4b01c..767ff82f1fb6 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -2023,6 +2023,13 @@ Superuser created successfully.
           hydrus manual</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The classic Squeak virtual machine has been replaced by the
+          OpenSmalltalk VM. Unlike the former, the latter is compatible
+          with contemporary Squeak v5 images.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 5abfa6beb106..1efa5c689eff 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -549,3 +549,5 @@ In addition to numerous new and upgraded packages, this release has the followin
 - RetroArch has been upgraded from version `1.8.5` to `1.9.13.2`. Since the previous release was quite old, if you're having issues after the upgrade, please delete your `$XDG_CONFIG_HOME/retroarch/retroarch.cfg` file.
 
 - hydrus has been upgraded from version `438` to `463`. Since upgrading between releases this old is advised against, be sure to have a backup of your data before upgrading. For details, see [the hydrus manual](https://hydrusnetwork.github.io/hydrus/help/getting_started_installing.html#big_updates).
+
+- The classic Squeak virtual machine has been replaced by the OpenSmalltalk VM. Unlike the former, the latter is compatible with contemporary Squeak v5 images.
diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index 7d531181d1d0..dca5e0937400 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "format" ];
 
   meta = with lib; {
-    description = "Smalltalk programming language and environment";
+    description = "Classic Smalltalk virtual machine";
     longDescription = ''
       Squeak is a full-featured implementation of the Smalltalk programming
       language and environment based on (and largely compatible with) the
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2a641a2c78c..ba811905a704 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13089,8 +13089,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration CoreFoundation Security;
   };
 
+  squeakvm = callPackage ../development/compilers/squeak { };
   opensmalltalk-vm-squeak = callPackage ../development/compilers/opensmalltalk-vm-squeak { };
-  squeak = callPackage ../development/compilers/squeak { };
+  squeak = opensmalltalk-vm-squeak;
 
   squirrel-sql = callPackage ../development/tools/database/squirrel-sql {
     drivers = [ mssql_jdbc mysql_jdbc postgresql_jdbc ];
