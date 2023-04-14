From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot rewrites all boot files on every rebuild.
Date: Fri, 14 Apr 2023 15:36:59 +0000
Message-ID: <226168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226168
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When systemd-boot is enabled, all the files in `/boot/EFI/nixos` are rewritten on every rebuild. The `copy_if_not_exists` function in `systemd-boot-builder.py` is supposed to prevent this, but `remove_old_entries` is removing every file first.  It's supposed to add known files to an array called `known_paths` so that it doesn't delete them, but `@efiSysMountPoint@` is not included in the path when it's added, so the wrong path is added, and the files are deleted anyway.

Fixing this isn't so straightforward though, because of `append-initrd-secrets`. If you fix this bug, you will reveal a different bug. The `append-initrd-secrets` script has no way to know if secrets have already been appended or not. When you rebuild and an initrd already has secrets appended from a previous rebuild, that initrd will have secrets appended *again* if it isn't first removed and re-installed cleanly by `systemd-boot-builder.py`. I don't think this is a big deal most of the time, but for people with megabyte sized secret files, each being added again to every generation on every rebuild, the space will add up quickly and fill the fairly small ESP.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226168
