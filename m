From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] nixos/kexec-boot: move kernel params into file
Date: Mon, 28 Nov 2022 07:53:19 +0000
Message-ID: <203415.patch.e94f3767f167@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/e94f3767f167e3ed42d33bcc81e81b750fd99f9b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means the boot script no longer depends on the system and can
be factored out into a separate file without any substitutions.
---
 .../from_md/installation/installing-kexec.section.xml    | 6 ++++++
 .../doc/manual/installation/installing-kexec.section.md  | 1 +
 nixos/modules/installer/netboot/netboot.nix              | 9 +++++++--
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/installation/installing-kexec.section.xml b/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
index 8fb052fa460c..5ffe076045a7 100644
--- a/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
+++ b/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
@@ -42,6 +42,12 @@ nix-build -A kexecTarball.x86_64-linux '&lt;nixpkgs/nixos/release.nix&gt;'
         <literal>initrd</literal> (the initrd file)
       </para>
     </listitem>
+    <listitem>
+      <para>
+        <literal>kernel-params</literal> (the kernel command-line
+        parameters)
+      </para>
+    </listitem>
     <listitem>
       <para>
         <literal>kexec-boot</literal> (a shell script invoking
diff --git a/nixos/doc/manual/installation/installing-kexec.section.md b/nixos/doc/manual/installation/installing-kexec.section.md
index ff1224a787f8..7b0d6d7774ee 100644
--- a/nixos/doc/manual/installation/installing-kexec.section.md
+++ b/nixos/doc/manual/installation/installing-kexec.section.md
@@ -25,6 +25,7 @@ nix-build -A kexecTarball.x86_64-linux '<nixpkgs/nixos/release.nix>'
 This will create a `result` tarball containing the following:
  - `bzImage` (the Linux kernel)
  - `initrd` (the initrd file)
+ - `kernel-params` (the kernel command-line parameters)
  - `kexec-boot` (a shell script invoking `kexec`)
 
 This file is meant to be copied over to the other already running
diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index c2d5fffffee7..e1646786755b 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -112,11 +112,11 @@ with lib;
       SCRIPT_DIR=$( cd -- "$( dirname -- "''${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
       kexec --load ''${SCRIPT_DIR}/bzImage \
         --initrd=''${SCRIPT_DIR}/initrd.gz \
-        --command-line "init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}"
+        --command-line="$(< "''${SCRIPT_DIR}/kernel-params")"
       kexec -e
     '';
 
-    # A tree containing initrd.gz, bzImage and a kexec-boot script.
+    # A tree containing the kexec-boot script and its dependencies.
     system.build.kexecTree = pkgs.linkFarm "kexec-tree" [
       {
         name = "initrd.gz";
@@ -126,6 +126,11 @@ with lib;
         name = "bzImage";
         path = "${config.system.build.kernel}/${config.system.boot.loader.kernelFile}";
       }
+      {
+        name = "kernel-params";
+        path = pkgs.writeText "kernel-params"
+          "init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}";
+      }
       {
         name = "kexec-boot";
         path = config.system.build.kexecScript;
