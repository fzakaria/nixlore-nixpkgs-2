From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: only mount if root
Date: Tue, 17 Jan 2023 10:40:49 +0000
Message-ID: <211218.patch.cd4f1a1df502@nixpkgs.nixlore.dev>
In-Reply-To: <211218@nixpkgs.nixlore.dev>
References: <211218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211218/commits/cd4f1a1df502f10a8494c5305121b1b9c4d80f63
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-install.sh | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)
 mode change 100644 => 100755 nixos/modules/installer/tools/nixos-install.sh

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
old mode 100644
new mode 100755
index 7247451a85d9..9f609cefe6ea
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -193,9 +193,11 @@ touch "$mountPoint/etc/NIXOS"
 # the root with `nixos-enter`.
 # Without this the bootloader installation may fail due to options that
 # contain paths referenced during evaluation, like initrd.secrets.
-mount --rbind --mkdir "$mountPoint" "$mountPoint$mountPoint"
-mount --make-rslave "$mountPoint$mountPoint"
-trap 'umount -R "$mountPoint$mountPoint" && rmdir "$mountPoint$mountPoint"' EXIT
+if (( EUID == 0 )); then
+    mount --rbind --mkdir "$mountPoint" "$mountPoint$mountPoint"
+    mount --make-rslave "$mountPoint$mountPoint"
+    trap 'umount -R "$mountPoint$mountPoint" && rmdir "$mountPoint$mountPoint"' EXIT
+fi
 
 # Switch to the new system configuration.  This will install Grub with
 # a menu default pointing at the kernel/initrd/etc of the new
