From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: grub.efiInstallAsRemovable invert default
Date: Wed, 22 Jun 2022 17:47:39 +0000
Message-ID: <178611.patch.6aab40f3c5b7@nixpkgs.nixlore.dev>
In-Reply-To: <178611@nixpkgs.nixlore.dev>
References: <178611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178611/commits/6aab40f3c5b7e9754ff89baafd0b1f79d3a471fd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore the traditional behavior of booting peripheral storage.
Machines that cannot boot from removable drives are the special
case, not the other way around. If this was not true then it would
not be possible to use the standard installation media.
---
 .../modules/system/boot/loader/grub/grub.nix  | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 1f915d1f419c..a5a975598fe2 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -620,37 +620,34 @@ in
       };
 
       efiInstallAsRemovable = mkOption {
-        default = false;
+        default = true;
         type = types.bool;
         description = ''
           Whether to invoke <literal>grub-install</literal> with
           <literal>--removable</literal>.</para>
 
-          <para>Unless you turn this on, GRUB will install itself somewhere in
+          <para>When this is disabled GRUB will install itself somewhere in
           <literal>boot.loader.efi.efiSysMountPoint</literal> (exactly where
           depends on other config variables). If you've set
           <literal>boot.loader.efi.canTouchEfiVariables</literal> *AND* you
           are currently booted in UEFI mode, then GRUB will use
           <literal>efibootmgr</literal> to modify the boot order in the
           EFI variables of your firmware to include this location. If you are
-          *not* booted in UEFI mode at the time GRUB is being installed, the
-          NVRAM will not be modified, and your system will not find GRUB at
-          boot time. However, GRUB will still return success so you may miss
-          the warning that gets printed ("<literal>efibootmgr: EFI variables
-          are not supported on this system.</literal>").</para>
-
-          <para>If you turn this feature on, GRUB will install itself in a
+          *not* booted in UEFI mode at the time GRUB is being installed and
+          this option is disabled then NVRAM will not be modified, and your
+          system will not find GRUB at boot time. However, GRUB will still
+          return success so you may miss the warning that gets printed
+          ("<literal>efibootmgr: EFI variables are not supported on this
+          system.</literal>").</para>
+
+          <para>If this feature is not disabled GRUB will install itself in a
           special location within <literal>efiSysMountPoint</literal> (namely
           <literal>EFI/boot/boot$arch.efi</literal>) which the firmwares
           are hardcoded to try first, regardless of NVRAM EFI variables.</para>
 
-          <para>To summarize, turn this on if:
+          <para>To summarize, turn this off if:
           <itemizedlist>
-            <listitem><para>You are installing NixOS and want it to boot in UEFI mode,
-            but you are currently booted in legacy mode</para></listitem>
-            <listitem><para>You want to make a drive that will boot regardless of
-            the NVRAM state of the computer (like a USB "removable" drive)</para></listitem>
-            <listitem><para>You simply dislike the idea of depending on NVRAM
+            <listitem><para>You simply dislike the idea of not depending on NVRAM
             state to make your drive bootable</para></listitem>
           </itemizedlist>
         '';
