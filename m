From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Mon, 26 Dec 2022 10:56:52 +0000
Message-ID: <207038.c1365083830@nixpkgs.nixlore.dev>
In-Reply-To: <207038@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#issuecomment-1365083830
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installer tests before:

⚠︎ vm-test-run-installer-bcache failed with exit code 1 after ⏱︎ 3m7s
✔︎ vm-test-run-installer-luksroot-format1 ⏱︎ 3m6s
✔︎ vm-test-run-installer-simple ⏱︎ 3m6s
✔︎ vm-test-run-installer-swraid ⏱︎ 3m5s
✔︎ vm-test-run-installer-btrfsSubvolEscape ⏱︎ 3m6s
✔︎ vm-test-run-installer-separateBoot ⏱︎ 3m6s
✔︎ vm-test-run-installer-zfs-root ⏱︎ 3m5s
✔︎ vm-test-run-installer-simpleUefiGrub ⏱︎ 3m5s
✔︎ vm-test-run-installer-bcachefs-simple ⏱︎ 3m7s
✔︎ vm-test-run-installer-encryptedFSWithKeyfile ⏱︎ 3m6s
✔︎ vm-test-run-installer-simpleProvided ⏱︎ 3m5s
✔︎ vm-test-run-installer-luksroot-format1 ⏱︎ 3m6s
✔︎ vm-test-run-installer-bcachefs-encrypted ⏱︎ 3m7s
✔︎ vm-test-run-installer-luksroot-format2 ⏱︎ 3m6s
✔︎ vm-test-run-installer-simpleUefiSystemdBoot ⏱︎ 3m5s
✔︎ vm-test-run-installer-separateBootFat ⏱︎ 3m6s
✔︎ vm-test-run-installer-simpleSpecialised ⏱︎ 3m5s
✔︎ vm-test-run-installer-simpleLabels ⏱︎ 3m6s
✔︎ vm-test-run-installer-grub1 ⏱︎ 3m6s
✔︎ vm-test-run-installer-btrfsSubvols ⏱︎ 3m6s
✔︎ vm-test-run-installer-simpleUefiGrubSpecialisation ⏱︎ 3m5s
✔︎ vm-test-run-installer-lvm ⏱︎ 3m6s
✔︎ vm-test-run-installer-btrfsSubvolDefault ⏱︎ 3m6s
✔︎ vm-test-run-installer-btrfsSimple ⏱︎ 3m6s
✔︎ vm-test-run-installer-bcachefs-multi ⏱︎ 3m7s

Installer tests after:

┃ ✔︎ vm-test-run-installer-simpleUefiSystemdBoot ⏱︎ 6m5s
┃ ✔︎ vm-test-run-installer-zfs-root ⏱︎ 6m8s
┃ ✔︎ vm-test-run-installer-swraid ⏱︎ 6m10s
┃ ✔︎ vm-test-run-installer-simpleUefiGrubSpecialisation ⏱︎ 6m10s
┃ ✔︎ vm-test-run-installer-simple ⏱︎ 6m10s
┃ ✔︎ vm-test-run-installer-simpleLabels ⏱︎ 6m10s
┃ ✔︎ vm-test-run-installer-separateBoot ⏱︎ 6m10s
┃ ✔︎ vm-test-run-installer-lvm ⏱︎ 6m10s
┃ ✔︎ vm-test-run-installer-simpleSpecialised ⏱︎ 6m10s
┃ ✔︎ vm-test-run-installer-simpleUefiGrub ⏱︎ 6m10s
┃ ✔︎ vm-test-run-installer-simpleProvided ⏱︎ 6m10s
┃ ✔︎ vm-test-run-installer-separateBootFat ⏱︎ 6m11s
┃ ✔︎ vm-test-run-installer-luksroot-format2 ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-luksroot-format1 ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-luksroot-format1 ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-grub1 ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-encryptedFSWithKeyfile ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-btrfsSubvols ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-btrfsSubvolEscape ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-btrfsSubvolDefault ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-btrfsSimple ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-bcachefs-simple ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-bcachefs-multi ⏱︎ 6m25s
┃ ⚠︎ vm-test-run-installer-bcachefs-encrypted failed with exit code 1 after ⏱︎ 6m25s
┃ ✔︎ vm-test-run-installer-bcache ⏱︎ 6m25s

No regressions.
