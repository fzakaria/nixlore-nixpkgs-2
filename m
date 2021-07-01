From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos: use only URI fragment in manual options links
Date: Thu, 01 Jul 2021 13:22:41 +0000
Message-ID: <128885.patch.ef37170c6dee@nixpkgs.nixlore.dev>
In-Reply-To: <128885@nixpkgs.nixlore.dev>
References: <128885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128885/commits/ef37170c6dee5ce3c98126e12d09541fdf1e82ea
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration/config-file.section.md      |  2 +-
 .../configuration/modularity.section.md       | 10 +++++-----
 .../configuration/config-file.section.xml     |  6 +++---
 .../configuration/modularity.section.xml      | 20 +++++++++----------
 4 files changed, 18 insertions(+), 20 deletions(-)

diff --git a/nixos/doc/manual/configuration/config-file.section.md b/nixos/doc/manual/configuration/config-file.section.md
index 9254544177cc..f21ba113bf8c 100644
--- a/nixos/doc/manual/configuration/config-file.section.md
+++ b/nixos/doc/manual/configuration/config-file.section.md
@@ -30,7 +30,7 @@ enable the Apache HTTP Server with `/webroot` as the document root.
 
 Sets can be nested, and in fact dots in option names are shorthand for
 defining a set containing another set. For instance,
-[`services.httpd.enable`](options.html#opt-services.httpd.enable) defines a set named
+[](#opt-services.httpd.enable) defines a set named
 `services` that contains a set named `httpd`, which in turn contains an
 option definition named `enable` with value `true`. This means that the
 example above can also be written as:
diff --git a/nixos/doc/manual/configuration/modularity.section.md b/nixos/doc/manual/configuration/modularity.section.md
index 23854cb503e0..3395ace20c4f 100644
--- a/nixos/doc/manual/configuration/modularity.section.md
+++ b/nixos/doc/manual/configuration/modularity.section.md
@@ -34,9 +34,9 @@ Here, we include two modules from the same directory, `vpn.nix` and
 ```
 
 Note that both `configuration.nix` and `kde.nix` define the option
-[`environment.systemPackages`](options.html#opt-environment.systemPackages). When multiple modules define an
+[](#opt-environment.systemPackages). When multiple modules define an
 option, NixOS will try to *merge* the definitions. In the case of
-[`environment.systemPackages`](options.html#opt-environment.systemPackages), that's easy: the lists of
+[](#opt-environment.systemPackages), that's easy: the lists of
 packages can simply be concatenated. The value in `configuration.nix` is
 merged last, so for list-type options, it will appear at the end of the
 merged list. If you want it to appear first, you can use `mkBefore`:
@@ -49,7 +49,7 @@ This causes the `kvm-intel` kernel module to be loaded before any other
 kernel modules.
 
 For other types of options, a merge may not be possible. For instance,
-if two modules define [`services.httpd.adminAddr`](options.html#opt-services.httpd.adminAddr),
+if two modules define [](#opt-services.httpd.adminAddr),
 `nixos-rebuild` will give an error:
 
 ```plain
@@ -68,8 +68,8 @@ defined in other modules. This is what the `config` function argument is
 for: it contains the complete, merged system configuration. That is,
 `config` is the result of combining the configurations returned by every
 module [^1] . For example, here is a module that adds some packages to
-[`environment.systemPackages`](options.html#opt-environment.systemPackages) only if
-[`services.xserver.enable`](options.html#opt-services.xserver.enable) is set to `true` somewhere else:
+[](#opt-environment.systemPackages) only if
+[](#opt-services.xserver.enable) is set to `true` somewhere else:
 
 ```nix
 { config, pkgs, ... }:
diff --git a/nixos/doc/manual/from_md/configuration/config-file.section.xml b/nixos/doc/manual/from_md/configuration/config-file.section.xml
index b7ba17b8ceec..952c6e600302 100644
--- a/nixos/doc/manual/from_md/configuration/config-file.section.xml
+++ b/nixos/doc/manual/from_md/configuration/config-file.section.xml
@@ -37,9 +37,9 @@
   <para>
     Sets can be nested, and in fact dots in option names are shorthand
     for defining a set containing another set. For instance,
-    <link xlink:href="options.html#opt-services.httpd.enable"><literal>services.httpd.enable</literal></link>
-    defines a set named <literal>services</literal> that contains a set
-    named <literal>httpd</literal>, which in turn contains an option
+    <xref linkend="opt-services.httpd.enable" /> defines a set named
+    <literal>services</literal> that contains a set named
+    <literal>httpd</literal>, which in turn contains an option
     definition named <literal>enable</literal> with value
     <literal>true</literal>. This means that the example above can also
     be written as:
diff --git a/nixos/doc/manual/from_md/configuration/modularity.section.xml b/nixos/doc/manual/from_md/configuration/modularity.section.xml
index d5db37c13cfb..a7688090fcc5 100644
--- a/nixos/doc/manual/from_md/configuration/modularity.section.xml
+++ b/nixos/doc/manual/from_md/configuration/modularity.section.xml
@@ -40,12 +40,12 @@
   <para>
     Note that both <literal>configuration.nix</literal> and
     <literal>kde.nix</literal> define the option
-    <link xlink:href="options.html#opt-environment.systemPackages"><literal>environment.systemPackages</literal></link>.
-    When multiple modules define an option, NixOS will try to
+    <xref linkend="opt-environment.systemPackages" />. When multiple
+    modules define an option, NixOS will try to
     <emphasis>merge</emphasis> the definitions. In the case of
-    <link xlink:href="options.html#opt-environment.systemPackages"><literal>environment.systemPackages</literal></link>,
-    that’s easy: the lists of packages can simply be concatenated. The
-    value in <literal>configuration.nix</literal> is merged last, so for
+    <xref linkend="opt-environment.systemPackages" />, that’s easy: the
+    lists of packages can simply be concatenated. The value in
+    <literal>configuration.nix</literal> is merged last, so for
     list-type options, it will appear at the end of the merged list. If
     you want it to appear first, you can use
     <literal>mkBefore</literal>:
@@ -60,7 +60,7 @@ boot.kernelModules = mkBefore [ &quot;kvm-intel&quot; ];
   <para>
     For other types of options, a merge may not be possible. For
     instance, if two modules define
-    <link xlink:href="options.html#opt-services.httpd.adminAddr"><literal>services.httpd.adminAddr</literal></link>,
+    <xref linkend="opt-services.httpd.adminAddr" />,
     <literal>nixos-rebuild</literal> will give an error:
   </para>
   <programlisting>
@@ -89,11 +89,9 @@ services.httpd.adminAddr = pkgs.lib.mkForce &quot;bob@example.org&quot;;
         configuration value depends on itself.
       </para>
     </footnote> . For example, here is a module that adds some packages
-    to
-    <link xlink:href="options.html#opt-environment.systemPackages"><literal>environment.systemPackages</literal></link>
-    only if
-    <link xlink:href="options.html#opt-services.xserver.enable"><literal>services.xserver.enable</literal></link>
-    is set to <literal>true</literal> somewhere else:
+    to <xref linkend="opt-environment.systemPackages" /> only if
+    <xref linkend="opt-services.xserver.enable" /> is set to
+    <literal>true</literal> somewhere else:
   </para>
   <programlisting language="bash">
 { config, pkgs, ... }:
