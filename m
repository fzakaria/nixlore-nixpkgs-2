From: "Ben Price" <ben@brprice.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] docs: vm store is writable by default
Date: Fri, 16 Jul 2021 16:35:59 +0000
Message-ID: <130383.patch.ba5bc4ad2c31@nixpkgs.nixlore.dev>
In-Reply-To: <130383@nixpkgs.nixlore.dev>
References: <130383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130383/commits/ba5bc4ad2c31d6af145e176d62bf1e70a4a59624
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/writing-nixos-tests.section.md      |  8 ++++----
 .../development/writing-nixos-tests.section.xml     |  9 ++++-----
 nixos/doc/manual/man-nixos-rebuild.xml              | 13 ++++++++-----
 nixos/modules/virtualisation/qemu-vm.nix            | 13 ++++++++-----
 4 files changed, 24 insertions(+), 19 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 5bcdf6e58eb1..32354a7f946d 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -98,10 +98,10 @@ There are a few special NixOS options for test VMs:
 
 `virtualisation.writableStore`
 
-:   By default, the Nix store in the VM is not writable. If you enable
-    this option, a writable union file system is mounted on top of the
-    Nix store to make it appear writable. This is necessary for tests
-    that run Nix operations that modify the store.
+:   By default, the Nix store in the VM is writable - a writable union
+    file system is mounted on top of the shared host Nix store to make
+    it appear writable. This is necessary for tests that run Nix
+    operations that modify the store.
 
 For more options, see the module
 [`qemu-vm.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/qemu-vm.nix).
diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
index 308f7c6fb0f6..e043088d1af3 100644
--- a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
+++ b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
@@ -137,11 +137,10 @@ nixos-lib.runTest {
         </term>
         <listitem>
           <para>
-            By default, the Nix store in the VM is not writable. If you
-            enable this option, a writable union file system is mounted
-            on top of the Nix store to make it appear writable. This is
-            necessary for tests that run Nix operations that modify the
-            store.
+            By default, the Nix store in the VM is writable - a writable
+            union file system is mounted on top of the shared host Nix
+            store to make it appear writable. This is necessary for
+            tests that run Nix operations that modify the store.
           </para>
         </listitem>
       </varlistentry>
diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
index cab871661a75..448fbdb64bd8 100644
--- a/nixos/doc/manual/man-nixos-rebuild.xml
+++ b/nixos/doc/manual/man-nixos-rebuild.xml
@@ -319,11 +319,14 @@
       </para>
 
       <para>
-       The VM mounts the Nix store of the host through the 9P file system. The
-       host Nix store is read-only, so Nix commands that modify the Nix store
-       will not work in the VM. This includes commands such as
-       <command>nixos-rebuild</command>; to change the VM’s configuration,
-       you must halt the VM and re-run the commands above.
+       The VM mounts the Nix store of the host through the 9P file system.
+       The host Nix store is read-only. Depending on the value of the
+       configuration's <literal>virtualisation.writableStore</literal>, a
+       writable overlay may be added so that Nix commands that modify the Nix
+       store can work in the VM. (Note that this includes commands such as
+       <command>nixos-rebuild</command>; if this setting is
+       <literal>false</literal> then to change the VM’s configuration, you must
+       halt the VM and re-run the commands above.
       </para>
 
       <para>
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fb4fd957be27..e1c2bb52e52b 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1,11 +1,14 @@
 # This module creates a virtual machine from the NixOS configuration.
 # Building the `config.system.build.vm' attribute gives you a command
 # that starts a KVM/QEMU VM running the NixOS configuration defined in
-# `config'.  The Nix store is shared read-only with the host, which
-# makes (re)building VMs very efficient.  However, it also means you
-# can't reconfigure the guest inside the guest - you need to rebuild
-# the VM in the host.  On the other hand, the root filesystem is a
-# read/writable disk image persistent across VM reboots.
+# `config'.  The host's Nix store is shared read-only with the guest,
+# which makes (re)building VMs very efficient.  If
+# `virtualisation.writableStore` is `true` (the default), then an
+# overlay filesystem will be added to make the guest's store writable.
+# Note that if `writableStore = false`, you can't reconfigure the
+# guest inside the guest - you need to rebuild the VM in the host.  On
+# the other hand, the root filesystem is a read/writable disk image
+# persistent across VM reboots.
 
 { config, lib, pkgs, options, ... }:
 
