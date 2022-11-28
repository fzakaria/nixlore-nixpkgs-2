From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] nixos/kexec-boot: add `--ssh-authorized-keys` option
Date: Mon, 28 Nov 2022 07:53:29 +0000
Message-ID: <203415.patch.285d93c7b49a@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/285d93c7b49a12105b9fd26bb0b7f7eec0ed1d43
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow access to the system via SSH without rebuilding the entire
kexec tarball.
---
 nixos/modules/installer/netboot/kexec-boot.sh | 35 +++++++++++++++++--
 nixos/modules/installer/netboot/netboot.nix   |  7 ++++
 nixos/tests/kexec.nix                         |  4 ++-
 3 files changed, 43 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
index d64a63e431d3..774c5fba966c 100755
--- a/nixos/modules/installer/netboot/kexec-boot.sh
+++ b/nixos/modules/installer/netboot/kexec-boot.sh
@@ -2,10 +2,12 @@
 set -e
 
 kexecTree=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
+initrd=$kexecTree/initrd
 kernelParams=$(<"$kexecTree/kernel-params")
 
 usage() {
-    printf >&2 'usage: %s [%s]\n' "$0" \
+    printf >&2 'usage: %s [%s] [%s]\n' "$0" \
+        '--ssh-authorized-keys <file>' \
         '--append <cmdline>'
     exit 2
 }
@@ -13,6 +15,10 @@ usage() {
 while (( $# )); do
     arg=$1; shift 1
     case "$arg" in
+        --ssh-authorized-keys)
+            (( $# )) || usage
+            authorizedKeysFile=$1; shift 1
+            ;;
         --append)
             (( $# )) || usage
             kernelParams="$kernelParams $1"; shift 1
@@ -33,12 +39,37 @@ if (( EUID != 0 )); then
     exit 1
 fi
 
+cleanup() {
+    if [[ -v workDir ]]; then
+        rm -rf "$workDir"
+    fi
+}
+
+trap cleanup EXIT
+
+if [[ -v authorizedKeysFile ]]; then
+    workDir=$(mktemp -d --tmpdir nixos-kexec-initrd.XXXXXXXXXX)
+    keysDir=$workDir/overlay/etc/ssh/authorized_keys.d
+    mkdir -p -- "$keysDir"
+    install --mode=0644 -- "$authorizedKeysFile" "$keysDir/nixos"
+    {
+        (
+            cd -- "$workDir"
+            find overlay -print0 | cpio -o -H newc --null --quiet
+        )
+        cat -- "$initrd"
+    } >"$workDir/initrd"
+    initrd="$workDir/initrd"
+fi
+
 kexec --load \
     --kexec-syscall-auto \
-    --initrd="$kexecTree/initrd" \
+    --initrd="$initrd" \
     --append="$kernelParams" \
     -- "$kexecTree/kernel"
 
+cleanup
+
 if [[ -d /run/systemd/system ]] && command -v systemctl >/dev/null; then
     systemctl kexec
 else
diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index 55771766f730..6ae1475e1dd9 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -146,6 +146,13 @@ with lib;
 
     boot.loader.timeout = 10;
 
+    boot.initrd.postMountCommands = ''
+      # Copy any overlays from the kexec script.
+      if [[ -d /overlay ]]; then
+        cp -a --target-directory=/mnt-root /overlay/.
+      fi
+    '';
+
     boot.postBootCommands =
       ''
         # After booting, register the contents of the Nix store
diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
index 49c600bcf8d3..35b3aac2b3f3 100644
--- a/nixos/tests/kexec.nix
+++ b/nixos/tests/kexec.nix
@@ -37,10 +37,11 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     node2.shutdown()
 
     # Kexec node1 to the toplevel of node2 via the kexec-boot script
-    node1.succeed('touch /run/foo')
+    node1.succeed('printf test-key >/run/foo')
     node1.fail('hello')
     node1.execute(
         '${nodes.node2.config.system.build.kexecTree}/kexec-boot'
+        ' --ssh-authorized-keys /run/foo'
         ' --append nixos.foo=bar',
         check_return=False,
     )
@@ -51,6 +52,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     node1.succeed('! test -e /run/foo')
     node1.succeed('hello')
     node1.succeed('[ "$(hostname)" = "node2" ]')
+    node1.succeed('grep test-key /etc/ssh/authorized_keys.d/nixos')
     node1.succeed('grep nixos.foo=bar /proc/cmdline')
 
     node1.shutdown()
