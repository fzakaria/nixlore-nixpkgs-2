From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/manual: add slurm module re-write to 23.05 release notes
Date: Fri, 25 Feb 2022 10:45:47 +0000
Message-ID: <161815.patch.39f699a28114@nixpkgs.nixlore.dev>
In-Reply-To: <161815@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815/commits/39f699a281144c09b0676251333d771b23d7c60a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2305.section.xml | 49 +++++++++++++++++++
 .../manual/release-notes/rl-2305.section.md   | 34 +++++++++++++
 2 files changed, 83 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index 657b5c6f26d8..1c8c259549ff 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -148,6 +148,55 @@
           to <literal>false</literal>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The NixOS module for
+          <link linkend="opt-services.slurm.enableStools">Slurm</link>
+          has been converted to a
+          <link xlink:href="https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md">RFC
+          0042</link> conforming configuration. All settings related to
+          <literal>slurm.conf</literal>,
+          <literal>cgroups.conf</literal>, and
+          <literal>slurmdbd.conf</literal> are now in
+          <link linkend="opt-services.slurm.settings">services.slurm.settings</link>,
+          <link linkend="opt-services.slurm.settingsCgroup">services.slurm.settingsCgroup</link>,
+          and
+          <link linkend="opt-services.slurm.dbdserver.settings">services.slurm.dbdserver.settings</link>
+          respectively. The following example outlines how an existing
+          configuration can be re-written. Before NixOS 23.05:
+        </para>
+        <programlisting language="nix">
+  services.slurm = {
+    controlMachine = &quot;control&quot;;
+    nodeName = [ &quot;node[1-3] CPUs=1 State=UNKNOWN&quot; ];
+    partitionName = [ &quot;debug Nodes=node[1-3] Default=YES MaxTime=INFINITE State=UP&quot; ];
+    extraConfig = ''
+      AccountingStorageHost=dbd
+      AccountingStorageType=accounting_storage/slurmdbd
+    '';
+  };
+</programlisting>
+        <para>
+          From NixOS 23.05 onwards:
+        </para>
+        <programlisting language="nix">
+  services.slurm.settings = {
+    SlurmctldHost = &quot;control&quot;;
+    nodeName.&quot;node[1-3]&quot; = {
+      CPUs = 1;
+      State = &quot;UNKNOWN&quot;;
+    };
+    partitionName.debug = {
+      Nodes = &quot;node[1-3]&quot;;
+      Default = true;
+      MaxTime = &quot;INFINITE&quot;;
+      State = &quot;UP&quot;;
+    };
+    AccountingStorageHost = &quot;dbd&quot;;
+    AccountingStorageType = &quot;accounting_storage/slurmdbd&quot;;
+  };
+</programlisting>
+      </listitem>
       <listitem>
         <para>
           The EC2 image module previously detected and automatically
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 27bd64e514f1..d9f3eb42c34e 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -45,6 +45,40 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The Nginx module now validates the syntax of config files at build time. For more complex configurations (using `include` with out-of-store files notably) you may need to disable this check by setting [services.nginx.validateConfig](#opt-services.nginx.validateConfig) to `false`.
 
+- The NixOS module for [Slurm](#opt-services.slurm.enableStools) has been converted to a [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) conforming configuration. All settings related to `slurm.conf`, `cgroups.conf`, and `slurmdbd.conf` are now in [services.slurm.settings](#opt-services.slurm.settings),
+[services.slurm.settingsCgroup](#opt-services.slurm.settingsCgroup), and [services.slurm.dbdserver.settings](#opt-services.slurm.dbdserver.settings) respectively.
+  The following example outlines how an existing configuration can be re-written.
+  Before NixOS 23.05:
+  ```nix
+    services.slurm = {
+      controlMachine = "control";
+      nodeName = [ "node[1-3] CPUs=1 State=UNKNOWN" ];
+      partitionName = [ "debug Nodes=node[1-3] Default=YES MaxTime=INFINITE State=UP" ];
+      extraConfig = ''
+        AccountingStorageHost=dbd
+        AccountingStorageType=accounting_storage/slurmdbd
+      '';
+    };
+  ```
+  From NixOS 23.05 onwards:
+  ```nix
+    services.slurm.settings = {
+      SlurmctldHost = "control";
+      nodeName."node[1-3]" = {
+        CPUs = 1;
+        State = "UNKNOWN";
+      };
+      partitionName.debug = {
+        Nodes = "node[1-3]";
+        Default = true;
+        MaxTime = "INFINITE";
+        State = "UP";
+      };
+      AccountingStorageHost = "dbd";
+      AccountingStorageType = "accounting_storage/slurmdbd";
+    };
+  ```
+
 - The EC2 image module previously detected and automatically mounted ext3-formatted instance store devices and partitions in stage-1 (initramfs), storing `/tmp` on the first discovered device. This behaviour, which only catered to very specific use cases and could not be disabled, has been removed. Users relying on this should provide their own implementation, and probably use ext4 and perform the mount in stage-2.
 
 - The EC2 image module previously detected and activated swap-formatted instance store devices and partitions in stage-1 (initramfs). This behaviour has been removed. Users relying on this should provide their own implementation.
