From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nixos/kexec-boot: add `--append` option
Date: Mon, 28 Nov 2022 07:53:28 +0000
Message-ID: <203415.patch.001d9adafe2b@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/001d9adafe2b4f505f2b4347eb084ea53f8ce36a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow appending to the kernel command line without rebuilding the
entire kexec tarball in cases where this is necessary or at least
desirable to boot.
---
 nixos/modules/installer/netboot/kexec-boot.sh | 26 ++++++++++++++++---
 nixos/tests/kexec.nix                         |  7 ++++-
 2 files changed, 29 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
index 946741ceabc9..d64a63e431d3 100755
--- a/nixos/modules/installer/netboot/kexec-boot.sh
+++ b/nixos/modules/installer/netboot/kexec-boot.sh
@@ -1,6 +1,28 @@
 #!/usr/bin/env bash
 set -e
 
+kexecTree=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
+kernelParams=$(<"$kexecTree/kernel-params")
+
+usage() {
+    printf >&2 'usage: %s [%s]\n' "$0" \
+        '--append <cmdline>'
+    exit 2
+}
+
+while (( $# )); do
+    arg=$1; shift 1
+    case "$arg" in
+        --append)
+            (( $# )) || usage
+            kernelParams="$kernelParams $1"; shift 1
+            ;;
+        *)
+            usage
+            ;;
+    esac
+done
+
 if ! kexec --version &>/dev/null; then
     printf >&2 'kexec not found: please install kexec-tools\n'
     exit 1
@@ -11,12 +33,10 @@ if (( EUID != 0 )); then
     exit 1
 fi
 
-kexecTree=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
-
 kexec --load \
     --kexec-syscall-auto \
     --initrd="$kexecTree/initrd" \
-    --append="$(<"$kexecTree/kernel-params")" \
+    --append="$kernelParams" \
     -- "$kexecTree/kernel"
 
 if [[ -d /run/systemd/system ]] && command -v systemctl >/dev/null; then
diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
index 5616e82afad0..49c600bcf8d3 100644
--- a/nixos/tests/kexec.nix
+++ b/nixos/tests/kexec.nix
@@ -39,7 +39,11 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     # Kexec node1 to the toplevel of node2 via the kexec-boot script
     node1.succeed('touch /run/foo')
     node1.fail('hello')
-    node1.execute('${nodes.node2.config.system.build.kexecTree}/kexec-boot', check_return=False)
+    node1.execute(
+        '${nodes.node2.config.system.build.kexecTree}/kexec-boot'
+        ' --append nixos.foo=bar',
+        check_return=False,
+    )
     node1.connected = False
     node1.connect()
     node1.wait_for_unit("multi-user.target")
@@ -47,6 +51,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     node1.succeed('! test -e /run/foo')
     node1.succeed('hello')
     node1.succeed('[ "$(hostname)" = "node2" ]')
+    node1.succeed('grep nixos.foo=bar /proc/cmdline')
 
     node1.shutdown()
   '';
