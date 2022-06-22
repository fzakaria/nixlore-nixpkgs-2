From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: clean up the kernel building section a bit
Date: Wed, 22 Jun 2022 12:14:12 +0000
Message-ID: <178565.patch.5dba9b6d43f5@nixpkgs.nixlore.dev>
In-Reply-To: <178565@nixpkgs.nixlore.dev>
References: <178565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178565/commits/5dba9b6d43f52da715c9b94bd1f5cd9b398851fa
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- suggest overriding the existing kernel before using a fully custom config
- use consistent context (no `super`, just `pkgs`) everywhere
- replace `mptcp93` (long removed) in examples with a recent-ish kernel
- explain how to actually use the kernel in your config
- remove the awkward "make menuconfig" incantation (needs way more context than what's provided)
---
 .../configuration/linux-kernel.chapter.md     | 64 ++++++++--------
 .../configuration/linux-kernel.chapter.xml    | 73 +++++++++----------
 2 files changed, 64 insertions(+), 73 deletions(-)

diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
index 1d06543d4f1e..23041ee31a4c 100644
--- a/nixos/doc/manual/configuration/linux-kernel.chapter.md
+++ b/nixos/doc/manual/configuration/linux-kernel.chapter.md
@@ -72,48 +72,18 @@ boot.kernel.sysctl."net.ipv4.tcp_keepalive_time" = 120;
 sets the kernel's TCP keepalive time to 120 seconds. To see the
 available parameters, run `sysctl -a`.
 
-## Customize your kernel {#sec-linux-config-customizing}
+## Building a customized kernel {#sec-linux-config-customizing}
 
-The first step before compiling the kernel is to generate an appropriate
-`.config` configuration. Either you pass your own config via the
-`configfile` setting of `linuxKernel.manualConfig`:
+You can customize the default kernel configuration by overriding the arguments for your kernel package:
 
 ```nix
-custom-kernel = let base_kernel = linuxKernel.kernels.linux_4_9;
-  in super.linuxKernel.manualConfig {
-    inherit (super) stdenv hostPlatform;
-    inherit (base_kernel) src;
-    version = "${base_kernel.version}-custom";
-
-    configfile = /home/me/my_kernel_config;
-    allowImportFromDerivation = true;
-};
-```
-
-You can edit the config with this snippet (by default `make
-   menuconfig` won\'t work out of the box on nixos):
-
-```ShellSession
-nix-shell -E 'with import <nixpkgs> {}; kernelToOverride.overrideAttrs (o: {nativeBuildInputs=o.nativeBuildInputs ++ [ pkg-config ncurses ];})'
-```
-
-or you can let nixpkgs generate the configuration. Nixpkgs generates it
-via answering the interactive kernel utility `make config`. The answers
-depend on parameters passed to
-`pkgs/os-specific/linux/kernel/generic.nix` (which you can influence by
-overriding `extraConfig, autoModules,
-   modDirVersion, preferBuiltin, extraConfig`).
-
-```nix
-mptcp93.override ({
-  name="mptcp-local";
-
+let
+  baseKernel = pkgs.linuxKernel.kernels.linux_5_15;
+in baseKernel.override ({
   ignoreConfigErrors = true;
   autoModules = false;
   kernelPreferBuiltin = true;
 
-  enableParallelBuilding = true;
-
   extraConfig = ''
     DEBUG_KERNEL y
     FRAME_POINTER y
@@ -124,6 +94,30 @@ mptcp93.override ({
 });
 ```
 
+See `pkgs/os-specific/linux/kernel/generic.nix` for details on how these arguments
+affect the generated configuration.
+
+If you already have a generated configuration file, you can build a kernel that uses it with `linuxKernel.manualConfig`:
+
+```nix
+let
+  baseKernel = pkgs.linuxKernel.kernels.linux_5_15;
+in pkgs.linuxKernel.manualConfig {
+  inherit (pkgs) stdenv hostPlatform;
+  inherit (baseKernel) src;
+  version = "${baseKernel.version}-custom";
+
+  configfile = /home/me/my_kernel_config;
+  allowImportFromDerivation = true;
+};
+```
+
+Finally, to use your customized kernel package in your NixOS configuration, set
+
+```nix
+boot.kernelPackages = pkgs.linuxPackagesFor yourCustomKernel;
+```
+
 ## Developing kernel modules {#sec-linux-config-developing-modules}
 
 When developing kernel modules it\'s often convenient to run
diff --git a/nixos/doc/manual/from_md/configuration/linux-kernel.chapter.xml b/nixos/doc/manual/from_md/configuration/linux-kernel.chapter.xml
index a1d6815af29c..3c7ef9fe6afb 100644
--- a/nixos/doc/manual/from_md/configuration/linux-kernel.chapter.xml
+++ b/nixos/doc/manual/from_md/configuration/linux-kernel.chapter.xml
@@ -83,51 +83,19 @@ boot.kernel.sysctl.&quot;net.ipv4.tcp_keepalive_time&quot; = 120;
     available parameters, run <literal>sysctl -a</literal>.
   </para>
   <section xml:id="sec-linux-config-customizing">
-    <title>Customize your kernel</title>
+    <title>Building a customized kernel</title>
     <para>
-      The first step before compiling the kernel is to generate an
-      appropriate <literal>.config</literal> configuration. Either you
-      pass your own config via the <literal>configfile</literal> setting
-      of <literal>linuxKernel.manualConfig</literal>:
+      You can customize the default kernel configuration by overriding
+      the arguments for your kernel package:
     </para>
     <programlisting language="bash">
-custom-kernel = let base_kernel = linuxKernel.kernels.linux_4_9;
-  in super.linuxKernel.manualConfig {
-    inherit (super) stdenv hostPlatform;
-    inherit (base_kernel) src;
-    version = &quot;${base_kernel.version}-custom&quot;;
-
-    configfile = /home/me/my_kernel_config;
-    allowImportFromDerivation = true;
-};
-</programlisting>
-    <para>
-      You can edit the config with this snippet (by default
-      <literal>make menuconfig</literal> won't work out of the box on
-      nixos):
-    </para>
-    <programlisting>
-nix-shell -E 'with import &lt;nixpkgs&gt; {}; kernelToOverride.overrideAttrs (o: {nativeBuildInputs=o.nativeBuildInputs ++ [ pkg-config ncurses ];})'
-</programlisting>
-    <para>
-      or you can let nixpkgs generate the configuration. Nixpkgs
-      generates it via answering the interactive kernel utility
-      <literal>make config</literal>. The answers depend on parameters
-      passed to
-      <literal>pkgs/os-specific/linux/kernel/generic.nix</literal>
-      (which you can influence by overriding
-      <literal>extraConfig, autoModules, modDirVersion, preferBuiltin, extraConfig</literal>).
-    </para>
-    <programlisting language="bash">
-mptcp93.override ({
-  name=&quot;mptcp-local&quot;;
-
+let
+  baseKernel = pkgs.linuxKernel.kernels.linux_5_15;
+in baseKernel.override ({
   ignoreConfigErrors = true;
   autoModules = false;
   kernelPreferBuiltin = true;
 
-  enableParallelBuilding = true;
-
   extraConfig = ''
     DEBUG_KERNEL y
     FRAME_POINTER y
@@ -136,6 +104,35 @@ mptcp93.override ({
     DEBUG_INFO y
   '';
 });
+</programlisting>
+    <para>
+      See <literal>pkgs/os-specific/linux/kernel/generic.nix</literal>
+      for details on how these arguments affect the generated
+      configuration.
+    </para>
+    <para>
+      If you already have a generated configuration file, you can build
+      a kernel that uses it with
+      <literal>linuxKernel.manualConfig</literal>:
+    </para>
+    <programlisting language="bash">
+let
+  baseKernel = pkgs.linuxKernel.kernels.linux_5_15;
+in pkgs.linuxKernel.manualConfig {
+  inherit (pkgs) stdenv hostPlatform;
+  inherit (baseKernel) src;
+  version = &quot;${baseKernel.version}-custom&quot;;
+
+  configfile = /home/me/my_kernel_config;
+  allowImportFromDerivation = true;
+};
+</programlisting>
+    <para>
+      Finally, to use your customized kernel package in your NixOS
+      configuration, set
+    </para>
+    <programlisting language="bash">
+boot.kernelPackages = pkgs.linuxPackagesFor yourCustomKernel;
 </programlisting>
   </section>
   <section xml:id="sec-linux-config-developing-modules">
