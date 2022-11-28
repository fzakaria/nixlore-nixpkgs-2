From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] nixos/doc/installing-kexec: document new features
Date: Mon, 28 Nov 2022 07:53:30 +0000
Message-ID: <203415.patch.a6ce7b774e38@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/a6ce7b774e385dcb4d42525c3cae02ef2c7f97d1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installation/installing-kexec.section.xml | 51 ++++++++++++-------
 .../installation/installing-kexec.section.md  | 48 +++++++++++------
 2 files changed, 67 insertions(+), 32 deletions(-)

diff --git a/nixos/doc/manual/from_md/installation/installing-kexec.section.xml b/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
index c1fdb02885ea..f5c33be5ffb4 100644
--- a/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
+++ b/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
@@ -21,15 +21,11 @@
     however is rarely the case.
   </para>
   <para>
-    To build the necessary files from your current version of nixpkgs,
-    you can run:
-  </para>
-  <programlisting>
-nix-build -A kexecTarball.x86_64-linux '&lt;nixpkgs/nixos/release.nix&gt;'
-</programlisting>
-  <para>
-    This will create a <literal>result</literal> tarball containing the
-    following:
+    You can download a <literal>nixos.kexecTarball</literal> build
+    corresponding to your system from the <literal>nixos-YY.MM</literal>
+    jobsets (or <literal>trunk-combined</literal> for unstable) on
+    <link xlink:href="https://hydra.nixos.org/project/nixos">the NixOS
+    Hydra project</link>. This contains the following:
   </para>
   <itemizedlist spacing="compact">
     <listitem>
@@ -55,6 +51,13 @@ nix-build -A kexecTarball.x86_64-linux '&lt;nixpkgs/nixos/release.nix&gt;'
       </para>
     </listitem>
   </itemizedlist>
+  <para>
+    Alternatively, you can get a tarball corresponding to an existing
+    Nix installation’s current version of nixpkgs:
+  </para>
+  <programlisting>
+nix-build -A kexecTarball.x86_64-linux '&lt;nixpkgs/nixos/release.nix&gt;'
+</programlisting>
   <para>
     This file is meant to be copied over to the other already running
     Linux distribution.
@@ -66,20 +69,34 @@ nix-build -A kexecTarball.x86_64-linux '&lt;nixpkgs/nixos/release.nix&gt;'
     be booting into an (ephemeral) NixOS installation medium.
   </para>
   <para>
-    In case you want to describe your own system closure to kexec into,
-    instead of the default installer image, you can build your own
-    <literal>configuration.nix</literal>:
+    You can also enable SSH login as the <literal>nixos</literal> user
+    by specifying an authorized keys file, or append additional
+    parameters to the kernel command line:
+  </para>
+  <programlisting>
+./kexec-boot \
+  --ssh-authorized-keys ~/.ssh/authorized_keys \
+  --append 'panic=30 boot.panic_on_fail'
+</programlisting>
+  <para>
+    In case you want to customize things further, you can build your own
+    <literal>configuration.nix</literal> to describe a system closure to
+    kexec into instead of the default installer image:
   </para>
   <programlisting language="bash">
-{ modulesPath, ... }: {
+{ pkgs, modulesPath, ... }: {
   imports = [
     (modulesPath + &quot;/installer/netboot/netboot-minimal.nix&quot;)
   ];
 
-  services.openssh.enable = true;
-  users.users.root.openssh.authorizedKeys.keys = [
-    &quot;my-ssh-pubkey&quot;
-  ];
+  environment.systemPackages = [ pkgs.kakoune ];
+
+  users.users.nixos = {
+    shell = pkgs.fish;
+    openssh.authorizedKeys.keys = [
+      &quot;my-ssh-pubkey&quot;
+    ];
+  };
 }
 </programlisting>
   <programlisting>
diff --git a/nixos/doc/manual/installation/installing-kexec.section.md b/nixos/doc/manual/installation/installing-kexec.section.md
index 0f078eaa2629..c859dd3b0760 100644
--- a/nixos/doc/manual/installation/installing-kexec.section.md
+++ b/nixos/doc/manual/installation/installing-kexec.section.md
@@ -15,19 +15,23 @@ Note that kexec may not work correctly on some hardware, as devices are not
 fully re-initialized in the process. In practice, this however is rarely the
 case.
 
-To build the necessary files from your current version of nixpkgs,
-you can run:
-
-```ShellSession
-nix-build -A kexecTarball.x86_64-linux '<nixpkgs/nixos/release.nix>'
-```
-
-This will create a `result` tarball containing the following:
+You can download a `nixos.kexecTarball` build corresponding
+to your system from the `nixos-YY.MM` jobsets (or
+`trunk-combined` for unstable) on [the NixOS Hydra
+project](https://hydra.nixos.org/project/nixos). This contains the
+following:
  - `kernel` (the Linux kernel)
  - `initrd` (the initrd file)
  - `kernel-params` (the kernel command-line parameters)
  - `kexec-boot` (a shell script invoking `kexec`)
 
+Alternatively, you can get a tarball corresponding to an existing
+Nix installation's current version of nixpkgs:
+
+```ShellSession
+nix-build -A kexecTarball.x86_64-linux '<nixpkgs/nixos/release.nix>'
+```
+
 This file is meant to be copied over to the other already running
 Linux distribution.
 
@@ -35,19 +39,33 @@ Once you finish copying and extracting, execute `kexec-boot` *on the
 destination*, and after some seconds, the machine should be booting into an
 (ephemeral) NixOS installation medium.
 
-In case you want to describe your own system closure to kexec into, instead of
-the default installer image, you can build your own `configuration.nix`:
+You can also enable SSH login as the `nixos` user by specifying an authorized
+keys file, or append additional parameters to the kernel command line:
+
+```ShellSession
+./kexec-boot \
+  --ssh-authorized-keys ~/.ssh/authorized_keys \
+  --append 'panic=30 boot.panic_on_fail'
+```
+
+In case you want to customize things further, you can build your own
+`configuration.nix` to describe a system closure to kexec into instead of
+the default installer image:
 
 ```nix
-{ modulesPath, ... }: {
+{ pkgs, modulesPath, ... }: {
   imports = [
     (modulesPath + "/installer/netboot/netboot-minimal.nix")
   ];
 
-  services.openssh.enable = true;
-  users.users.root.openssh.authorizedKeys.keys = [
-    "my-ssh-pubkey"
-  ];
+  environment.systemPackages = [ pkgs.kakoune ];
+
+  users.users.nixos = {
+    shell = pkgs.fish;
+    openssh.authorizedKeys.keys = [
+      "my-ssh-pubkey"
+    ];
+  };
 }
 ```
 
