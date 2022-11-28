From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] nixos/kexec-boot: rename files in `kexecTree`
Date: Mon, 28 Nov 2022 07:53:22 +0000
Message-ID: <203415.patch.846556462507@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/84655646250771d0f5ef62a6fe18bf51a5e545a0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel isn't always a `bzImage` on other architectures, and the
`initrd.gz` is actually usually zstd-compressed these days. Give
them more neutral names to avoid confusion and to match the
{kernel,initrd,kernel-params} file names inside a built NixOS system.
---
 .../from_md/installation/installing-kexec.section.xml       | 2 +-
 nixos/doc/manual/installation/installing-kexec.section.md   | 2 +-
 nixos/modules/installer/netboot/kexec-boot.sh               | 4 ++--
 nixos/modules/installer/netboot/netboot.nix                 | 6 +++---
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/from_md/installation/installing-kexec.section.xml b/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
index 5ffe076045a7..c1fdb02885ea 100644
--- a/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
+++ b/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
@@ -34,7 +34,7 @@ nix-build -A kexecTarball.x86_64-linux '&lt;nixpkgs/nixos/release.nix&gt;'
   <itemizedlist spacing="compact">
     <listitem>
       <para>
-        <literal>bzImage</literal> (the Linux kernel)
+        <literal>kernel</literal> (the Linux kernel)
       </para>
     </listitem>
     <listitem>
diff --git a/nixos/doc/manual/installation/installing-kexec.section.md b/nixos/doc/manual/installation/installing-kexec.section.md
index 7b0d6d7774ee..0f078eaa2629 100644
--- a/nixos/doc/manual/installation/installing-kexec.section.md
+++ b/nixos/doc/manual/installation/installing-kexec.section.md
@@ -23,7 +23,7 @@ nix-build -A kexecTarball.x86_64-linux '<nixpkgs/nixos/release.nix>'
 ```
 
 This will create a `result` tarball containing the following:
- - `bzImage` (the Linux kernel)
+ - `kernel` (the Linux kernel)
  - `initrd` (the initrd file)
  - `kernel-params` (the kernel command-line parameters)
  - `kexec-boot` (a shell script invoking `kexec`)
diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
index 1b911766a3ab..0deec22e33f0 100755
--- a/nixos/modules/installer/netboot/kexec-boot.sh
+++ b/nixos/modules/installer/netboot/kexec-boot.sh
@@ -8,8 +8,8 @@ fi
 kexecTree=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
 
 kexec --load \
-    --initrd="$kexecTree/initrd.gz" \
+    --initrd="$kexecTree/initrd" \
     --command-line="$(<"$kexecTree/kernel-params")" \
-    -- "$kexecTree/bzImage"
+    -- "$kexecTree/kernel"
 
 kexec -e
diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index f5621a55895a..55771766f730 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -101,18 +101,18 @@ with lib;
       boot
     '';
 
-    # A script invoking kexec on ./bzImage and ./initrd.gz.
+    # A script invoking kexec to boot into the kernel and initrd.
     # Usually used through system.build.kexecTree, but exposed here for composability.
     system.build.kexecScript = ./kexec-boot.sh;
 
     # A tree containing the kexec-boot script and its dependencies.
     system.build.kexecTree = pkgs.linkFarm "kexec-tree" [
       {
-        name = "initrd.gz";
+        name = "initrd";
         path = "${config.system.build.netbootRamdisk}/initrd";
       }
       {
-        name = "bzImage";
+        name = "kernel";
         path = "${config.system.build.kernel}/${config.system.boot.loader.kernelFile}";
       }
       {
