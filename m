From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] nixos/kexec-boot: try to use `systemctl kexec`
Date: Mon, 28 Nov 2022 07:53:25 +0000
Message-ID: <203415.patch.bdbce0f3a196@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415/commits/bdbce0f3a196c9fb822027f3f66a1b6e2959859c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This performs a clean shutdown before executing the new
kernel, allowing services to be stopped and filesystems to be
unmounted properly.

Checking for `/run/systemd/system` matches the implementation of
`sd_booted(3)`, per the man page.
---
 nixos/modules/installer/netboot/kexec-boot.sh | 6 +++++-
 nixos/tests/kexec.nix                         | 4 ++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/netboot/kexec-boot.sh b/nixos/modules/installer/netboot/kexec-boot.sh
index 13e90a2d6c63..4bc8b3782329 100755
--- a/nixos/modules/installer/netboot/kexec-boot.sh
+++ b/nixos/modules/installer/netboot/kexec-boot.sh
@@ -18,4 +18,8 @@ kexec --load \
     --command-line="$(<"$kexecTree/kernel-params")" \
     -- "$kexecTree/kernel"
 
-kexec -e
+if [[ -d /run/systemd/system ]] && command -v systemctl >/dev/null; then
+    systemctl kexec
+else
+    kexec -e
+fi
diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
index 3f5a6f521af0..5616e82afad0 100644
--- a/nixos/tests/kexec.nix
+++ b/nixos/tests/kexec.nix
@@ -40,6 +40,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     node1.succeed('touch /run/foo')
     node1.fail('hello')
     node1.execute('${nodes.node2.config.system.build.kexecTree}/kexec-boot', check_return=False)
+    node1.connected = False
+    node1.connect()
+    node1.wait_for_unit("multi-user.target")
+
     node1.succeed('! test -e /run/foo')
     node1.succeed('hello')
     node1.succeed('[ "$(hostname)" = "node2" ]')
