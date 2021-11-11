From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfsUnstable: 2.1.1 -> 2021-11-11
Date: Thu, 11 Nov 2021 13:00:44 +0000
Message-ID: <145483.patch.72531ea54efe@nixpkgs.nixlore.dev>
In-Reply-To: <145483@nixpkgs.nixlore.dev>
References: <145483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145483/commits/72531ea54efe91a31c0e599d1a43d466df8835aa
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change zfsUnstable will always track the latest master branch
and has all kernel compatibility checks disabled. This allows using
zfsUnstable with kernels that have not been marked compatible by
upstream.
---
 .../from_md/release-notes/rl-2111.section.xml | 11 +++++++++
 .../manual/release-notes/rl-2111.section.md   |  2 ++
 nixos/modules/tasks/filesystems/zfs.nix       | 10 ++++----
 pkgs/os-specific/linux/zfs/default.nix        | 24 +++++++++----------
 4 files changed, 31 insertions(+), 16 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index d9bb1f0a0d33..3a44f805ab3a 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -1325,6 +1325,17 @@ Superuser created successfully.
           <literal>services.ddclient.passwordFile</literal>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The <literal>zfsUnstable</literal> package now tracks the
+          OpenZFS master branch and disables the kernel compatibility
+          checks. This way it can always be used with the latest kernel
+          even if it has not been marked compatible by upstream. The
+          documentation of the
+          <literal>boot.zfs.enableUnstable</literal> option has been
+          updated to reflect this change.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-21.11-notable-changes">
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 24d874738884..4884c2ded02c 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -398,6 +398,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The `services.ddclient.password` option was removed, and replaced with `services.ddclient.passwordFile`.
 
+- The `zfsUnstable` package now tracks the OpenZFS master branch and disables the kernel compatibility checks. This way it can always be used with the latest kernel even if it has not been marked compatible by upstream. The documentation of the `boot.zfs.enableUnstable` option has been updated to reflect this change.
+
 ## Other Notable Changes {#sec-release-21.11-notable-changes}
 
 
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 65364801c32a..a9549a69702f 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -121,10 +121,12 @@ in
         description = ''
           Use the unstable zfs package. This might be an option, if the latest
           kernel is not yet supported by a published release of ZFS. Enabling
-          this option will install a development version of ZFS on Linux. The
-          version will have already passed an extensive test suite, but it is
-          more likely to hit an undiscovered bug compared to running a released
-          version of ZFS on Linux.
+          this option will install a development version of ZFS on Linux.
+
+          <emphasis>Caution</emphasis>: This version will track the OpenZFS
+          master branch and has all kernel compatibility checks disabled. It is
+          therefore more likely to hit an undiscovered bug compared to running a
+          released version of OpenZFS.
           '';
       };
 
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 8e2345ec3a4e..0ed00b2c3ae4 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -225,18 +225,18 @@ in {
   };
 
   zfsUnstable = common {
-    # check the release notes for compatible kernels
-    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.15";
-    latestCompatibleLinuxPackages = linuxPackages_5_14;
-
-    # this package should point to a version / git revision compatible with the latest kernel release
-    # IMPORTANT: Always use a tagged release candidate or commits from the
-    # zfs-<version>-staging branch, because this is tested by the OpenZFS
-    # maintainers.
-    version = "2.1.1";
-    # rev = "0000000000000000000000000000000000000000";
-
-    sha256 = "sha256-UUuJa5w/GsEvsgH/BnXFsP/dsOt9wwmPqKzDxLPrhiY=";
+    # kernel compatibility checks are disabled
+    kernelCompatible = true;
+    latestCompatibleLinuxPackages = pkgs.linuxPackages_latest;
+
+    # this package should always point to a commit on the master branch.
+    # DO NOT set this to a tag of a release or release candidate because this
+    # usually implies a downgrade from the master branch which has a potentially
+    # incompatible pool format
+    version = "2021-11-11";
+    rev = "c23803be84cb5cc9d98186221f4106a9962dfc45";
+
+    sha256 = "sha256-outvCyHh48SncJsfKK3a58AXJwvU802n/m6IL8BF1t8=";
 
     isUnstable = true;
   };
