From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.os-prober: fix filesystem for Debian
Date: Thu, 22 Jun 2023 19:14:53 +0000
Message-ID: <239243.patch.a5aed449e373@nixpkgs.nixlore.dev>
In-Reply-To: <239243@nixpkgs.nixlore.dev>
References: <239243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239243/commits/a5aed449e373e5db7cb09a49ba3ca715f05d7a0d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian's e2fsprogs does not understand the metadata_csum_seed ext4
feature, which our e2fsprogs enables by default, so we have to disable
it.

(cherry picked from commit ee0c8cd15cd4ef5c3cf2292dc7c760de5e709eac)
---
 nixos/tests/os-prober.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index 8f3e2494047c..0f7b723d5b3b 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -8,7 +8,7 @@ let
       ${parted}/bin/parted --script /dev/vda mklabel msdos
       ${parted}/sbin/parted --script /dev/vda -- mkpart primary ext2 1M -1s
       mkdir /mnt
-      ${e2fsprogs}/bin/mkfs.ext4 /dev/vda1
+      ${e2fsprogs}/bin/mkfs.ext4 -O '^metadata_csum_seed' /dev/vda1
       ${util-linux}/bin/mount -t ext4 /dev/vda1 /mnt
 
       if test -e /mnt/.debug; then
