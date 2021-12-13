From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: new option unsafeDisableVersionCheck
Date: Mon, 13 Dec 2021 18:08:18 +0000
Message-ID: <150580.patch.bfdcf6aea714@nixpkgs.nixlore.dev>
In-Reply-To: <150580@nixpkgs.nixlore.dev>
References: <150580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150580/commits/bfdcf6aea71461b2dd7cb7eca9e1dbac821de2b6
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml | 12 +++++++++++-
 .../manual/release-notes/rl-2205.section.md   |  5 +++++
 nixos/modules/system/boot/kernel.nix          |  3 +++
 nixos/modules/tasks/filesystems/zfs.nix       | 19 +++++++++++++++++++
 4 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 2a65b2f11a88..3f4fbf05f1c0 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -87,7 +87,7 @@
   </section>
   <section xml:id="sec-release-22.05-notable-changes">
     <title>Other Notable Changes</title>
-    <itemizedlist spacing="compact">
+    <itemizedlist>
       <listitem>
         <para>
           The option
@@ -113,6 +113,16 @@
           socket <literal>/run/redis-${serverName}/redis.sock</literal>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          There is a new option
+          <literal>boot.zfs.unsafeDisableVersionCheck</literal> for
+          people living on the bleeding edge, which allows compiling the
+          ZFS kernel module against kernel versions that are not
+          officially supported upstream. To prevent people from
+          accidentally using it, a big fat warning was added.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 2c75718bb1ed..1cfd2f869d19 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -51,3 +51,8 @@ In addition to numerous new and upgraded packages, this release has the followin
   are only accessible by default
   to the members of the Unix group `redis-${serverName}`
   through the Unix socket `/run/redis-${serverName}/redis.sock`.
+
+- There is a new option `boot.zfs.unsafeDisableVersionCheck` for people living
+  on the bleeding edge, which allows compiling the ZFS kernel module against
+  kernel versions that are not officially supported upstream. To prevent people
+  from accidentally using it, a big fat warning was added.
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index d147155d796c..6fdacd2b25af 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -43,6 +43,9 @@ in
           kernelPatches = (originalArgs.kernelPatches or []) ++ kernelPatches;
           features = lib.recursiveUpdate super.kernel.features features;
         });
+      } // optionalAttrs config.boot.zfs.unsafeDisableVersionCheck {
+        zfs = super.zfs.overrideAttrs (_: { meta.broken = false; });
+        zfsUnstable = super.zfsUnstable.overrideAttrs (_: { meta.broken = false; });
       });
       # We don't want to evaluate all of linuxPackages for the manual
       # - some of it might not even evaluate correctly.
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 65364801c32a..1557d8e057a3 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -115,6 +115,21 @@ in
         description = "True if ZFS filesystem support is enabled";
       };
 
+      unsafeDisableVersionCheck = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          This will disable the kernel version compatibility check of the ZFS
+          kernel module that is normally in place. Hence this allows the user to
+          compile (or at least attempt to compile) the ZFS kernel module against
+          kernel versions that are not officially supported by upstream.
+
+          <emphasis>Caution</emphasis>: You are entering UNSUPPORTED
+          territory. Here be dragons, pool corruption and data loss! You have
+          been warned.
+        '';
+      };
+
       enableUnstable = mkOption {
         type = types.bool;
         default = false;
@@ -399,6 +414,10 @@ in
         }
       ];
 
+      warnings = mkIf cfgZfs.unsafeDisableVersionCheck [
+        "You have disabled the ZFS kernel module version check. This can lead to pool corruption or data loss."
+      ];
+
       boot = {
         kernelModules = [ "zfs" ];
 
