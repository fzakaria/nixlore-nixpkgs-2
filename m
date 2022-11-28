From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] nixos/release: replace `kexec` with `kexecTarball`
Date: Mon, 28 Nov 2022 07:53:18 +0000
Message-ID: <203415.patch.cffbfda0b158@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/cffbfda0b158171ebb106db5c79f920c3eb497b3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more useful for installation, as the standalone tarball can
be downloaded directly from Hydra (potentially avoiding the need
to install Nix or download the phantom dependencies the initrd has
on its constituent derivations), and is easier to transfer than the
symlinked tree.
---
 .../installation/installing-kexec.section.xml | 29 ++++++++-----------
 .../installation/installing-kexec.section.md  | 24 +++++++--------
 nixos/release.nix                             |  4 +--
 3 files changed, 24 insertions(+), 33 deletions(-)

diff --git a/nixos/doc/manual/from_md/installation/installing-kexec.section.xml b/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
index 46ea0d59b6c3..8fb052fa460c 100644
--- a/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
+++ b/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
@@ -25,11 +25,11 @@
     you can run:
   </para>
   <programlisting>
-nix-build -A kexec.x86_64-linux '&lt;nixpkgs/nixos/release.nix&gt;'
+nix-build -A kexecTarball.x86_64-linux '&lt;nixpkgs/nixos/release.nix&gt;'
 </programlisting>
   <para>
-    This will create a <literal>result</literal> directory containing
-    the following:
+    This will create a <literal>result</literal> tarball containing the
+    following:
   </para>
   <itemizedlist spacing="compact">
     <listitem>
@@ -44,25 +44,20 @@ nix-build -A kexec.x86_64-linux '&lt;nixpkgs/nixos/release.nix&gt;'
     </listitem>
     <listitem>
       <para>
-        <literal>kexec-boot</literal> (a shellscript invoking
+        <literal>kexec-boot</literal> (a shell script invoking
         <literal>kexec</literal>)
       </para>
     </listitem>
   </itemizedlist>
   <para>
-    These three files are meant to be copied over to the other already
-    running Linux Distribution.
+    This file is meant to be copied over to the other already running
+    Linux distribution.
   </para>
   <para>
-    Note it’s symlinks pointing elsewhere, so <literal>cd</literal> in,
-    and use <literal>scp * root@$destination</literal> to copy it over,
-    rather than rsync.
-  </para>
-  <para>
-    Once you finished copying, execute <literal>kexec-boot</literal>
-    <emphasis>on the destination</emphasis>, and after some seconds, the
-    machine should be booting into an (ephemeral) NixOS installation
-    medium.
+    Once you finish copying and extracting, execute
+    <literal>kexec-boot</literal> <emphasis>on the
+    destination</emphasis>, and after some seconds, the machine should
+    be booting into an (ephemeral) NixOS installation medium.
   </para>
   <para>
     In case you want to describe your own system closure to kexec into,
@@ -83,8 +78,8 @@ nix-build -A kexec.x86_64-linux '&lt;nixpkgs/nixos/release.nix&gt;'
 </programlisting>
   <programlisting>
 nix-build '&lt;nixpkgs/nixos&gt;' \
-  --arg configuration ./configuration.nix
-  --attr config.system.build.kexecTree
+  --arg configuration ./configuration.nix \
+  --attr config.system.build.kexecTarball
 </programlisting>
   <para>
     Make sure your <literal>configuration.nix</literal> does still
diff --git a/nixos/doc/manual/installation/installing-kexec.section.md b/nixos/doc/manual/installation/installing-kexec.section.md
index 286cbbda6a69..ff1224a787f8 100644
--- a/nixos/doc/manual/installation/installing-kexec.section.md
+++ b/nixos/doc/manual/installation/installing-kexec.section.md
@@ -19,23 +19,20 @@ To build the necessary files from your current version of nixpkgs,
 you can run:
 
 ```ShellSession
-nix-build -A kexec.x86_64-linux '<nixpkgs/nixos/release.nix>'
+nix-build -A kexecTarball.x86_64-linux '<nixpkgs/nixos/release.nix>'
 ```
 
-This will create a `result` directory containing the following:
+This will create a `result` tarball containing the following:
  - `bzImage` (the Linux kernel)
  - `initrd` (the initrd file)
- - `kexec-boot` (a shellscript invoking `kexec`)
+ - `kexec-boot` (a shell script invoking `kexec`)
 
-These three files are meant to be copied over to the other already running
-Linux Distribution.
+This file is meant to be copied over to the other already running
+Linux distribution.
 
-Note it's symlinks pointing elsewhere, so `cd` in, and use
-`scp * root@$destination` to copy it over, rather than rsync.
-
-Once you finished copying, execute `kexec-boot` *on the destination*, and after
-some seconds, the machine should be booting into an (ephemeral) NixOS
-installation medium.
+Once you finish copying and extracting, execute `kexec-boot` *on the
+destination*, and after some seconds, the machine should be booting into an
+(ephemeral) NixOS installation medium.
 
 In case you want to describe your own system closure to kexec into, instead of
 the default installer image, you can build your own `configuration.nix`:
@@ -53,11 +50,10 @@ the default installer image, you can build your own `configuration.nix`:
 }
 ```
 
-
 ```ShellSession
 nix-build '<nixpkgs/nixos>' \
-  --arg configuration ./configuration.nix
-  --attr config.system.build.kexecTree
+  --arg configuration ./configuration.nix \
+  --attr config.system.build.kexecTarball
 ```
 
 Make sure your `configuration.nix` does still import `netboot-minimal.nix` (or
diff --git a/nixos/release.nix b/nixos/release.nix
index 919aa86a2d63..cb3341b7b8a5 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -151,12 +151,12 @@ in rec {
   # Build the initial ramdisk so Hydra can keep track of its size over time.
   initialRamdisk = buildFromConfig ({ ... }: { }) (config: config.system.build.initialRamdisk);
 
-  kexec = forMatchingSystems supportedSystems (system: (import lib/eval-config.nix {
+  kexecTarball = forMatchingSystems supportedSystems (system: (import lib/eval-config.nix {
     inherit system;
     modules = [
       ./modules/installer/netboot/netboot-minimal.nix
     ];
-  }).config.system.build.kexecTree);
+  }).config.system.build.kexecTarball);
 
   netboot = forMatchingSystems supportedSystems (system: makeNetboot {
     module = ./modules/installer/netboot/netboot-minimal.nix;
