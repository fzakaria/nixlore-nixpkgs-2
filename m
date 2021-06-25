From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/doc: adjust to the new structure of kernel packages
Date: Fri, 25 Jun 2021 19:05:13 +0000
Message-ID: <128134.patch.66fe28972494@nixpkgs.nixlore.dev>
In-Reply-To: <128134@nixpkgs.nixlore.dev>
References: <128134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128134/commits/66fe289724941cfe2037decf42190360aa37c928
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/configuration/linux-kernel.xml | 38 ++++++++++---------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/nixos/doc/manual/configuration/linux-kernel.xml b/nixos/doc/manual/configuration/linux-kernel.xml
index 529ac1b1cd46..2675220b3a80 100644
--- a/nixos/doc/manual/configuration/linux-kernel.xml
+++ b/nixos/doc/manual/configuration/linux-kernel.xml
@@ -9,12 +9,14 @@
   <option>boot.kernelPackages</option>. For instance, this selects the Linux
   3.10 kernel:
 <programlisting>
-<xref linkend="opt-boot.kernelPackages"/> = pkgs.linuxPackages_3_10;
+<xref linkend="opt-boot.kernelPackages"/> = pkgs.linuxKernel.packages.linux_3_10;
 </programlisting>
   Note that this not only replaces the kernel, but also packages that are
-  specific to the kernel version, such as the NVIDIA video drivers. This
-  ensures that driver packages are consistent with the kernel.
- </para>
+specific to the kernel version, such as the NVIDIA video drivers. This ensures that driver packages are consistent with the kernel.
+  </para>
+  <para>
+  While <varname>pkgs.linuxKernel.packages</varname> contains all available kernel packages, you may want to use one of the unversioned <varname>pkgs.linuxPackages_*</varname> aliases such as <varname>pkgs.linuxPackages_latest</varname>, that are kept up to date with new versions.
+  </para>
  <para>
   The default Linux kernel configuration should be fine for most users. You can
   see the configuration of your current kernel with the following command:
@@ -27,14 +29,13 @@ zcat /proc/config.gz
 linkend="sec-customising-packages" />). For instance, to enable support
   for the kernel debugger KGDB:
 <programlisting>
-nixpkgs.config.packageOverrides = pkgs:
-  { linux_3_4 = pkgs.linux_3_4.override {
-      extraConfig =
-        ''
-          KGDB y
-        '';
-    };
+nixpkgs.config.packageOverrides = pkgs: pkgs.lib.recursiveUpdate pkgs {
+  linuxKernel.kernels.linux_5_10 = pkgs.linuxKernel.kernels.linux_5_10.override {
+    extraConfig = ''
+      KGDB y
+    '';
   };
+};
 </programlisting>
   <varname>extraConfig</varname> takes a list of Linux kernel configuration
   options, one per line. The name of the option should not include the prefix
@@ -73,15 +74,16 @@ nixpkgs.config.packageOverrides = pkgs:
    The first step before compiling the kernel is to generate an appropriate
    <literal>.config</literal> configuration. Either you pass your own config
    via the <literal>configfile</literal> setting of
-   <literal>linuxManualConfig</literal>:
+   <literal>linuxKernel.manualConfig</literal>:
 <screen><![CDATA[
-  custom-kernel = super.linuxManualConfig {
-    inherit (super) stdenv hostPlatform;
-    inherit (linux_4_9) src;
-    version = "${linux_4_9.version}-custom";
+  custom-kernel = let base_kernel = linuxKernel.kernels.linux_4_9;
+    in super.linuxKernel.manualConfig {
+      inherit (super) stdenv hostPlatform;
+      inherit (base_kernel) src;
+      version = "${base_kernel.version}-custom";
 
-    configfile = /home/me/my_kernel_config;
-    allowImportFromDerivation = true;
+      configfile = /home/me/my_kernel_config;
+      allowImportFromDerivation = true;
   };
   ]]></screen>
    You can edit the config with this snippet (by default <command>make
